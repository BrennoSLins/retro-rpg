extends Resource
class_name HeroData

@export_category("Informações")
@export var name : String = "Hero"
@export var sprite : Texture2D
@export_group("Visuals")
@export var mugshot : Texture2D
@export var ui_img : Texture2D

@export_category("Atributos")
@export var basehp : float = 0
@export var basemp : float = 0
@export var attributes : Dictionary = {
	Genum.CharacterAttributes.STR : 0, # 0
	Genum.CharacterAttributes.DEF : 0, # 1
	Genum.CharacterAttributes.INT : 0, # 2
	Genum.CharacterAttributes.AGI : 0, # 3
	Genum.CharacterAttributes.CON : 0, # 4
	Genum.CharacterAttributes.DEX : 0 # 5
}
@export var skills : Array[SkillData] = []

@export var level : int = 1
var experience : int = 0
var available_stat_points : int = 0

@export_category("Afinidades")
@export var resist : Array[Genum.Elements]
@export var weakness : Array[Genum.Elements]

var max_xp: int:
	get:
		return 50 * (level * 2)

func check_lvlup() -> bool:
	if experience >= max_xp:
		experience -= max_xp
		level += 1
		available_stat_points += 2
		return true
	else:
		return false


func change_attribute(att: Genum.CharacterAttributes, amount: int):
	attributes[att] += amount
