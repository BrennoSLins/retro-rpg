extends RefCounted
class_name BattleActionManager

var battle_rules : BattleRules = preload("uid://k0nncqfmswx").new()
var battle_ui : BattleUI
var active_hero_units: Array[BattleUnit] = []
var active_enemy_units: Array[BattleUnit] = []

var tree : SceneTree

func enemy_action(enemy: BattleUnit):
	# For buff tracking
	enemy.is_turn = true
	
	# Arrow indicator
	enemy.arrow_indicator.self_modulate = Color(255, 0, 0, 1)
	
	# Dead check
	if active_hero_units.size() == 0: return
	
	# Pick target
	var target = active_hero_units.pick_random()
	
	# Pick skill
	var selectedskill = enemy.unit_data.skills.pick_random()
	
	# Attack
	var damage = battle_rules.damage_formula(enemy, target, selectedskill)
	battle_ui.main_text.text = enemy.unit_data.name + " attacks " + target.unit_data.name + " for " + str(damage) + " damage!"
	await tree.create_timer(1.0).timeout
	
	# Check player death
	if target.current_hp <= 0:
		active_hero_units.erase(target)
		
	battle_ui.show_arrow(enemy, false)

func skill_on_unit(user: BattleUnit, target: BattleUnit, skill: SkillData):
	match skill.behavior:
		Genum.ItemBehavior.DAMAGE:
			var value = battle_rules.damage_formula(user,target,skill)
			return value
		Genum.ItemBehavior.BUFF:
			var added_buff = skill.buffs[0]
			user.change_mana(-skill.mp_cost)
			target.add_buff(added_buff)

func item_used(item: ItemData, current_hero: BattleUnit):
	match item.targettype:
		Genum.TargetType.SINGLE_ENEMY:
			current_hero.selected_action = item
			SignalBus.change_battlestate.emit(Genum.BattleState.SELECTING_TARGET)
			battle_ui.main_text.text = "Using " + item.name + ". Select target"
			return false
		
		Genum.TargetType.ALL_ENEMIES:
			for enemy in active_enemy_units.duplicate():
				battle_rules.item_on_unit(item, enemy)
				
				# Check and removes
				if enemy.current_hp <= 0:
					active_enemy_units.erase(enemy)
					SignalBus.update_lists.emit(active_hero_units, active_enemy_units)
					enemy.queue_free()
				
			
			battle_ui.main_text.text = current_hero.unit_data.name + " usou " + item.name + "!"
			await tree.create_timer(2.0).timeout
			
			Player.inventory.erase(item)
			return true
			
		Genum.TargetType.SINGLE_ALLY:
			return
		Genum.TargetType.ALL_ALLIES: 
			return
		Genum.TargetType.SELF: 
			match item.stats:
				Genum.CharacterStats.HP:
					battle_rules.item_on_unit(item, current_hero)
					
				Genum.CharacterStats.MP:
					battle_rules.item_on_unit(item, current_hero)
				
			battle_ui.main_text.text = current_hero.unit_data.name + " usou " + item.name + "!"
			await tree.create_timer(1.0).timeout
			
			return true

func on_hero_action(user: BattleUnit, target: BattleUnit, action: Resource):
	match action.behavior:
		Genum.ItemBehavior.HEAL:
			if action.stats == Genum.CharacterStats.HP:
				if action is SkillData:
					var value = action.calculate_value(user.unit_data)
					target.change_health(value)
					battle_ui.main_text.text = user.unit_data.name + " heals for " + str(value) + "!"
				else: # Is item
					var value = target.change_health(action.value)
					battle_ui.main_text.text = user.unit_data.name + " heals for " + str(value) + "!"
				
			elif action.stats == Genum.CharacterStats.MP:
				if action is SkillData:
					var value = action.calculate_value(user.unit_data)
					target.change_mana(value)
					battle_ui.main_text.text = user.unit_data.name + " restores " + str(value) + " MP!"
				else: # Is item
					var value = target.change_health(action.value)
					battle_ui.main_text.text = user.unit_data.name + " restores " + str(value) + " MP!"
		
		Genum.ItemBehavior.BUFF:
			var added_buff = action.buffs[0]
			user.change_mana(-action.mp_cost)
			target.add_buff(added_buff)
	
	return true
	
	await tree.create_timer(0.5).timeout
