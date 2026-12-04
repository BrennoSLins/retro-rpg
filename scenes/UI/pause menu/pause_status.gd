extends Control

@onready var name_label: Label = $VBoxContainer/Name
@onready var lv_label: Label = $VBoxContainer/Level
@onready var exp_label: Label = $VBoxContainer/Experience

# Attributes values
@onready var str_value: Label = $VBoxContainer/AttributesContainer/StrContainer/ActualValue
@onready var def_value: Label = $VBoxContainer/AttributesContainer/DefContainer/ActualValue
@onready var int_value: Label = $VBoxContainer/AttributesContainer/IntContainer/ActualValue
@onready var agi_value: Label = $VBoxContainer/AttributesContainer/AgiContainer/ActualValue
@onready var con_value: Label = $VBoxContainer/AttributesContainer/ConContainer/ActualValue
@onready var dex_value: Label = $VBoxContainer/AttributesContainer/DexContainer/ActualValue


# Called when the node enters the scene tree for the first time.
func set_data(hero: HeroData):
	# Sets basic text
	name_label.text = hero.name
	lv_label.text = "Level: " + str(hero.level)
	exp_label.text = "Experience: " + str(hero.experience)
	
	# Sets attributes text
	str_value.text = str(hero.attributes[Genum.CharacterAttributes.STR])
	def_value.text = str(hero.attributes[Genum.CharacterAttributes.DEF])
	int_value.text = str(hero.attributes[Genum.CharacterAttributes.INT])
	agi_value.text = str(hero.attributes[Genum.CharacterAttributes.AGI])
	con_value.text = str(hero.attributes[Genum.CharacterAttributes.CON])
	dex_value.text = str(hero.attributes[Genum.CharacterAttributes.DEX])

func clear():
	pass
