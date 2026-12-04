extends Resource
class_name EnemyData

@export_category("Informações")
@export var name : String = "Enemy"
@export var sprite : Texture2D
@export var is_boss : bool

@export_category("Atributos")
@export var basehp : float = 0
@export var basemp : float = 0
@export var level : int = 1
@export var attributes : Dictionary = {
	Genum.CharacterAttributes.STR : 0, # 0
	Genum.CharacterAttributes.DEF : 0, # 1
	Genum.CharacterAttributes.INT : 0, # 2
	Genum.CharacterAttributes.AGI : 0, # 3
	Genum.CharacterAttributes.CON : 0, # 4
	Genum.CharacterAttributes.DEX : 0 # 5
}
@export var skills : Array[SkillData] = []

@export_category("Afinidades")
@export var resist : Array[Genum.Elements]
@export var weakness : Array[Genum.Elements]

@export_category("Loot Drop")
@export var loot : Array[ItemData]
var experience : int = 10 * level

@export_group("Valores de gold")
@export var mingold : int = 0
@export var maxgold : int = 10
