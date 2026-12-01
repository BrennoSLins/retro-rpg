extends Control

@onready var image: TextureRect = $TextureRect
@onready var name_label: Label = $VBoxContainer/Name

# Level values
@onready var lv_label: Label = $VBoxContainer/Level
@onready var lv_bar: TextureProgressBar = $VBoxContainer/Level/ProgressBar
@onready var lv_values: Label = $VBoxContainer/Level/Values

# HP Values
@onready var hp_label: Label = $VBoxContainer/HP
@onready var hp_bar: TextureProgressBar = $VBoxContainer/HP/ProgressBar
@onready var hp_values: Label = $VBoxContainer/HP/Values

# MP Values
@onready var mp_label: Label = $VBoxContainer/MP
@onready var mp_bar: TextureProgressBar = $VBoxContainer/MP/ProgressBar
@onready var mp_values: Label = $VBoxContainer/MP/Values

# Variables
@onready var pause_menu: Control = $"../../.."
@onready var button: Button = $Button
var data : HeroData


func set_data(hero: HeroData, hero_status: Dictionary):
	# Sets data from HeroData
	image.texture = hero.ui_img
	name_label.text = hero.name
	data = hero
	# Sets level stuffs
	lv_values.text = str(hero.level)
	lv_bar.min_value = 0
	lv_bar.max_value = hero.max_xp
	lv_bar.value = hero.experience
	
	# Sets data from Dictionary
	# HP
	hp_values.text = str(hero_status["current_hp"]) + " / " + str(hero_status["max_hp"])
	hp_bar.min_value = 0
	hp_bar.max_value = hero_status["max_hp"]
	hp_bar.value = hero_status["current_hp"]
	# MP
	mp_values.text = str(hero_status["current_mp"]) + " / " + str(hero_status["max_mp"])
	mp_bar.min_value = 0
	mp_bar.max_value = hero_status["max_mp"]
	mp_bar.value = hero_status["current_mp"]
	

func _on_button_pressed() -> void:
	if pause_menu.is_choosing:
		pause_menu.hero_selected.emit(data, self)
