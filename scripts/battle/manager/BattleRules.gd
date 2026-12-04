extends RefCounted
class_name BattleRules

func damage_formula(attacker: BattleUnit, victim: BattleUnit, skill: SkillData):
	# Gets skill damage
	var skilldmg = skill.calculate_value(attacker.unit_data)
	var victim_def = victim.unit_data.attributes[1]
	var finaldmg = skilldmg - victim_def
	
	if finaldmg < 0:
		finaldmg = 0
	
	var is_weak = check_weakness(skill, victim)
	if is_weak:
		finaldmg *= 2
	
	var is_resistant = check_resist(skill, victim)
	if is_resistant:
		finaldmg /= 2
	
	attacker.change_mana(-skill.mp_cost)
	victim.change_health(-finaldmg)
	
	return finaldmg

func heal_formula(healer: BattleUnit, healed: BattleUnit, skill: SkillData):
	# Gets skill damage
	var healvalue = skill.calculate_damage(healer.unit_data)
	
	if healvalue < 0:
		healvalue = 0
	
	if healvalue >= healed.max_hp:
		healvalue = healed.max_hp
	
	healer.change_mana(-skill.mp_cost)
	healed.change_health(healvalue)
	
	return healvalue

func item_on_unit(item: ItemData, target: BattleUnit):
	match item.behavior:
		Genum.ItemBehavior.DAMAGE:
			target.change_health(-item.value)
		Genum.ItemBehavior.HEAL:
			if item.stats == Genum.CharacterStats.HP:
				target.change_health(item.value)
			else:
				target.change_mana(item.value)

func check_weakness(skill: SkillData, target: BattleUnit):
	var skill_element = skill.element
	
	if target.unit_data.weakness.has(skill_element):
		return true
	else:
		return false

func check_resist(skill: SkillData, target: BattleUnit):
	var skill_element = skill.element
	
	if target.unit_data.resist.has(skill_element):
		return true
	else:
		return false
