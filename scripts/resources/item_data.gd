extends Resource
class_name ItemData

@export var name : String = "Item"
@export_multiline var description : String = "ItemDescription"
@export var sprite : Texture2D
@export var itemtype: Genum.ItemType
@export var behavior: Genum.ItemBehavior

@export_group("Combat Values")
@export var stats : Genum.CharacterStats
@export var value : int
@export var targettype : Genum.TargetType
