extends Control
class_name BattleManager

# Managers
@onready var battle_ui: Control = $BattleUI
var turn_manager : TurnManager
var action_manager : BattleActionManager

# Blueprint
@export var battle_unit_scene : PackedScene
@export var party_info_scene : PackedScene
@export var skill_info_scene : PackedScene

# Lists (who is alive)
var active_hero_units: Array[BattleUnit] = []
var active_enemy_units: Array[BattleUnit] = []

# Heroes data backup
var att_backup : Array[HeroData] = []

var current_hero_index : int = 0

var battle_state: Genum.BattleState

func _ready() -> void:
	turn_manager = preload("uid://cyxxf5kgqyaqi").new()
	action_manager = preload("uid://1l8vx7lowe8m").new()
	
	# Refs for the managers
	action_manager.tree = get_tree()
	action_manager.battle_ui = battle_ui
	turn_manager.battle_ui = battle_ui
	
	# Connects turn manager's signals
	turn_manager.advance_index.connect(set_index)
	turn_manager.start_player_turn.connect(start_player_turn)
	turn_manager.start_enemy_phase.connect(enemy_phase)
	
	# SignalBus signals
	SignalBus.battle_result.connect(battle_over)
	SignalBus.change_battlestate.connect(set_battlestate)
	SignalBus.update_lists.connect(update_lists)
	
	update_lists(active_hero_units, active_enemy_units)

func update_lists(active_hero: Array[BattleUnit], active_enemy: Array[BattleUnit]):
	turn_manager.active_hero_units = active_hero
	turn_manager.active_enemy_units = active_enemy
	
	action_manager.active_hero_units = active_hero
	action_manager.active_enemy_units = active_enemy

func set_index(amount: int):
	current_hero_index = amount

func set_battlestate(state: Genum.BattleState):
	battle_state = state
	battle_ui.battle_state = state
	turn_manager.battle_state = state

func create_unit(unit_info):
	if unit_info is EnemyData:
		var unit = battle_unit_scene.instantiate()
		
		# Add to screen
		battle_ui.enemy_container.add_child(unit)
		
		# Setup data
		unit.set_data(unit_info)
		
		# Update actual health
		unit.current_hp = unit_info.basehp
		unit.max_hp = unit_info.basehp
		
		# Makes arrow invisible
		battle_ui.show_arrow(unit, false)
		
		# Connect click signal
		unit.on_selected.connect(_on_enemy_selected)
		
		# Add to active lists
		active_enemy_units.append(unit)
	
	elif unit_info is Dictionary:
		# Dead check
		if unit_info["current_hp"] <= 0:
			return #skips and goes to the next hero
			
		var unit = battle_unit_scene.instantiate()
		
		battle_ui.player_container.add_child(unit)
		
		# Acessing and setting data from dictionary
		unit.set_data(unit_info["data"])
		
		# Update actual health
		unit.current_hp = unit_info["current_hp"]
		unit.max_hp = unit_info["max_hp"]
		
		# Update actual mp
		unit.current_mp = unit_info["current_mp"]
		unit.max_mp = unit_info["max_mp"]
		
		# Data link
		unit.linked_status = unit_info
		
		# Data backup
		att_backup.append(unit_info["data"].duplicate(true))
		
		# Connect click signal
		unit.on_selected.connect(_on_hero_selected)
		
		# Flip texture and makes arrow invisible
		unit.texture.flip_h = false
		battle_ui.show_arrow(unit, false)
		
		# Append
		active_hero_units.append(unit)
		
		# Handles info container
		var infobar = party_info_scene.instantiate()
		
		battle_ui.info_container.add_child(infobar)
		
		infobar.set_data(unit_info)

func initialize_combat(enemy_data: Array, party_status: Array, road_map: Array):
	# Spawn enemies loop
	for enemy in enemy_data:
		create_unit(enemy)
	
	# Spawn party loop
	for hero in party_status:
		create_unit(hero)
		print("Hero Created: " + str(hero))
	
	# Sets road and BG from overworld
	battle_ui.road.texture = road_map[0]
	battle_ui.back_ground.texture = road_map[1]
	
	start_player_turn()
	update_lists(active_hero_units, active_enemy_units)

func start_player_turn():
	battle_ui.switch_info(false)
	battle_ui.reset_ui(active_hero_units[current_hero_index])
	active_hero_units[current_hero_index].is_turn = true


##################################  Button handles #####################################

# Attack handles
func _on_attack_button_pressed() -> void:
	battle_ui.switch_info(true)
	
	battle_ui.show_skills(active_hero_units[current_hero_index], "skill")
	
	battle_ui.lock_buttons(true)

func _on_skill_selected(skill_data: SkillData):
	if active_hero_units[current_hero_index].current_mp < skill_data.mp_cost:
		battle_ui.main_text.text = "Mana insuficiente!"
		return 
	
	if skill_data.target_type == Genum.TargetType.SINGLE_ALLY:
		battle_ui.switch_info(false)
	
	active_hero_units[current_hero_index].selected_action = skill_data
	set_battlestate(Genum.BattleState.SELECTING_TARGET)
	battle_ui.main_text.text = "Using " + skill_data.name + ". Select target"

func _on_hero_selected(hero_unit):
	if battle_state == Genum.BattleState.SELECTING_TARGET:
		if active_hero_units[current_hero_index].selected_action.target_type != Genum.TargetType.SINGLE_ALLY:
			return
		
		action_manager.on_hero_action(active_hero_units[current_hero_index], hero_unit, active_hero_units[current_hero_index].selected_action)
		set_battlestate(Genum.BattleState.PLAYER_TURN)
		
	battle_ui.clear_actions()
	await get_tree().create_timer(1.0).timeout
	
	turn_manager.advance_turn()

func _on_enemy_selected(enemy_unit):
	if battle_state == Genum.BattleState.SELECTING_TARGET:
		battle_ui.clear_actions()
		
		if active_hero_units[current_hero_index].selected_action is SkillData:
			var damage = action_manager.skill_on_unit(active_hero_units[current_hero_index], enemy_unit, active_hero_units[current_hero_index].selected_action)
			battle_ui.main_text.text = active_hero_units[current_hero_index].unit_data.name + " attacks for " + str(damage) + " damage!"
			await get_tree().create_timer(0.5).timeout
		
		elif active_hero_units[current_hero_index].selected_action is ItemData:
			var damage = action_manager.item_on_unit(active_hero_units[current_hero_index].selected_action, enemy_unit)
			battle_ui.main_text.text = active_hero_units[current_hero_index].selected_action.name + " causes " + str(damage) + " damage!"
		
		# Check and removes
		if enemy_unit.current_hp <= 0:
			active_enemy_units.erase(enemy_unit)
			update_lists(active_hero_units, active_enemy_units)
			enemy_unit.queue_free()
		
		await get_tree().create_timer(1.0).timeout
		
		turn_manager.advance_turn()

# End of attack handles

func _on_run_button_pressed() -> void:
	AudioManager.is_combatbgm_playing.emit(false)
	get_tree().paused = false
	queue_free()

func _on_return_button_pressed() -> void:
	battle_ui.clear_actions()
	battle_ui.switch_info(false)
	battle_ui.reset_ui(active_hero_units[current_hero_index])

func _on_guard_button_pressed() -> void:
	battle_ui.show_arrow(active_hero_units[current_hero_index], false)
	active_hero_units[current_hero_index].add_buff(preload("uid://icj3ftloeiqc"))
	turn_manager.advance_turn()

func _on_focus_button_pressed() -> void:
	battle_ui.show_arrow(active_hero_units[current_hero_index], false)
	active_hero_units[current_hero_index].change_mana(+3)
	
	turn_manager.advance_turn()

# Item handles
func _on_item_button_pressed() -> void:
	battle_ui.switch_info(true)
	
	if Player.inventory.size() == 0:
		battle_ui.main_text.text = "Você não tem itens!"
		await get_tree().create_timer(1.5).timeout
		start_player_turn()
		battle_ui.switch_info(false)
		return
	
	battle_ui.show_skills(active_hero_units[current_hero_index], "item")
	battle_ui.lock_buttons(true)

func _on_item_selected(item_data: ItemData):
	battle_ui.clear_actions()
	
	var advance : bool = await action_manager.item_used(item_data, active_hero_units[current_hero_index])
	Player.inventory.erase(item_data)
	if advance:
		turn_manager.advance_turn()

func enemy_phase():
	battle_ui.lock_buttons(true)
	battle_ui.main_text.text = "Its their turn."
	
	await get_tree().create_timer(1.0).timeout
	
	# Enemy loop
	for enemy in active_enemy_units:
		await action_manager.enemy_action(enemy)
		
	# Check player death
	if active_hero_units.size() <= 0:
		battle_over(false)
	else:
		turn_manager.end_enemy_turn()

func battle_over(result: bool):
	if result:
		for i in range(Player.party.size()):
			for combat_hero in att_backup:
				if combat_hero.name == Player.party[i].name:
					Player.party[i] = combat_hero
		
		battle_ui.main_text.text = "You mogged them!"
		await get_tree().create_timer(2.0).timeout
		
		AudioManager.is_combatbgm_playing.emit(false)
		get_tree().paused = false
		queue_free()
	else:
		battle_ui.main_text.text = "You got mogged!"
		await get_tree().create_timer(2.0).timeout
		
		get_tree().paused = false
		get_tree().reload_current_scene()
