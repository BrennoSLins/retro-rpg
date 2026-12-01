extends Control

@onready var skill_image: TextureRect = $HBoxContainer/SkillImage
@onready var skill_name: Label = $HBoxContainer/SkillName
@onready var skill_description: Label = $HBoxContainer/SkillDescription
@onready var skill_cost: Label = $HBoxContainer/SkillCost
@onready var skill_data

var can_use : bool = true
@onready var button: Button = $Button


# Signal
@warning_ignore('unused_signal')
signal on_selected(skill_instance)

func _on_button_pressed() -> void:
	if can_use:
		on_selected.emit(skill_data)

func set_data(data):
	if not can_use:
		button.disabled = !can_use
	
	if data is SkillData:
		skill_image.texture = data.sprite
		skill_description.text = data.description
		skill_name.text = data.name
		skill_cost.text = "COST: " + str(data.mp_cost)
		skill_data = data
	
	elif data is ItemData:
		skill_image.texture = data.sprite
		skill_description.text = data.description
		var attribute_name = GameEnums.CharacterStats.keys()[data.stats]
		skill_name.text = data.name
		if data.itemtype == 2:
			skill_cost.text = "Key Item"
		else:
			skill_cost.text = "EFFECT: " + attribute_name + " " + str(data.value)
		skill_data = data
