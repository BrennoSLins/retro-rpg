extends Resource
class_name SkillData

@export_category("Basic Info")
@export var name : String = "SkillName"
@export_multiline var description : String = "SkillDescription"
@export var sprite : Texture2D

@export_category("Combat Options")
@export var multiplier : float = 1.2
@export var mp_cost : int = 0
@export var main_attribute : Genum.CharacterAttributes
@export var element : Genum.Elements
@export var behavior : Genum.ItemBehavior
@export var stats : Genum.CharacterStats
@export var target_type : Genum.TargetType
@export_group("Buffs & Debuffs")
@export var buffs : Array[BuffData]

func calculate_value(attacker_data: Resource):
	var statvalue: int = attacker_data.attributes[main_attribute]
	var value = statvalue * multiplier
	return int(value)

func can_use(user: BattleUnit):
	if user.current_mp < mp_cost:
		return false
	else:
		return true
