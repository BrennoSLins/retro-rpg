extends Control
class_name BattleUI

var battle_state : Genum.BattleState
@onready var BattleManager: Control = $".."

# Blueprints
var skill_info_scene : PackedScene = preload("uid://db3bvopudowj5")

# Background control

@onready var back_ground: TextureRect = $"../BattleLayout/BackGround"
@onready var road: TextureRect = $"../Road"

# Buttons
@onready var attack_button: Button = $"../ButtonsContainer/Action buttons/AttackButton"
@onready var run_button: Button = $"../ButtonsContainer/Action buttons/RunButton"
@onready var guard_button: Button = $"../ButtonsContainer/Action buttons/GuardButton"
@onready var focus_button: Button = $"../ButtonsContainer/Action buttons/FocusButton"
@onready var item_button: Button = $"../ButtonsContainer/Action buttons/ItemButton"

# Layout
@onready var main_text: Label = $"../TextContainer/MainText"
@onready var player_container: HBoxContainer = $"../BattleLayout/BattleArea/PlayerContainer"
@onready var enemy_container: HBoxContainer = $"../BattleLayout/BattleArea/EnemyContainer"

@onready var info_panel: PanelContainer = $"../PartyInfoContainer"
@onready var action_info_panel: PanelContainer = $"../ActionInfoContainer"

@onready var info_container: VBoxContainer = $"../PartyInfoContainer/VBoxContainer"
@onready var action_info_container: VBoxContainer = $"../ActionInfoContainer/ScrollContainer/VBoxContainer"

func set_bg(new_road: Texture2D, bg: Texture2D):
	# Sets combat BG
	road.texture = new_road
	back_ground.texture = bg

func show_arrow(unit: BattleUnit, switch: bool):
	if switch:
		unit.arrow_indicator.self_modulate = Color(1, 1, 1, 1)
	else:
		unit.arrow_indicator.self_modulate = Color(1, 1, 1, 0)

func reset_ui(unit: BattleUnit):
	# Reset UI
	attack_button.disabled = false
	guard_button.disabled = false
	focus_button.disabled = false
	item_button.disabled = false
	run_button.disabled = false
	main_text.text = "It's " + unit.unit_data.name + "'s turn!"
	show_arrow(unit, true)

func lock_buttons(switch: bool):
	attack_button.disabled = switch
	run_button.disabled = switch
	guard_button.disabled = switch
	focus_button.disabled = switch
	item_button.disabled = switch

func switch_info(switch: bool):
	info_panel.visible = !switch
	action_info_panel.visible = switch

func clear_actions():
	# Resets action info container to party info
	for child in action_info_container.get_children():
		child.queue_free()
		
	switch_info(false)

func show_skills(hero_unit: Control, type: String):
	# Instantiates skills in info container
	if type == "skill":
		for skill in hero_unit.unit_data.skills:
			
			var skillinfo = skill_info_scene.instantiate()
			
			# Add to screen
			action_info_container.add_child(skillinfo)
			
			# Setup data
			skillinfo.set_data(skill)
			
			# Connect click signal
			skillinfo.on_selected.connect(BattleManager._on_skill_selected)
		
	elif type == "item":
		# Instantiates items in info container
		for item in Player.inventory:
			if item.itemtype == Genum.ItemType.COMBAT_ITEM:
				var iteminfo = skill_info_scene.instantiate()
			
				# Add to screen
				action_info_container.add_child(iteminfo)
			
				# Setup data
				iteminfo.set_data(item)
			
				# Connect click signal
				iteminfo.on_selected.connect(BattleManager._on_item_selected)
