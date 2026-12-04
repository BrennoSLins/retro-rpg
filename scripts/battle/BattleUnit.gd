extends Control
class_name BattleUnit

# Node variables
@onready var name_label: Label = $VBoxContainer/Name
@onready var texture: TextureRect = $VBoxContainer/UnitTexture
@onready var arrow_indicator: TextureRect = $VBoxContainer/ArrowIndicator
@onready var health_bar: TextureProgressBar = $VBoxContainer/UnitTexture/HealthBar
@onready var health_label: Label = $VBoxContainer/UnitTexture/HealthLabel
@onready var afflict_container: HBoxContainer = $AfflictContainer

# Afflict scene
var afflict_scene : PackedScene = preload("uid://cvpo0lymlpusm")

# Data variables
@onready var selected_action : Resource
var inflicted_buffs : Dictionary = {}
var is_turn : bool = false

# Button click signal
@warning_ignore('unused_signal')
signal on_selected(unit_instance)

# Health and mana track variables
var current_hp : int
var max_hp : int
var current_mp : int
var max_mp : int

# Player's data variable
var linked_status : Dictionary = {}

# Unit resource variable
var unit_data : Resource #EnemyData or HeroData

func set_data(resource):
	unit_data = resource
	name_label.text = resource.name
	texture.texture = resource.sprite
	
	if unit_data is EnemyData:
		health_bar.visible = true
		health_label.visible = true
		health_bar.value = unit_data.basehp
		health_bar.max_value = unit_data.basehp
		health_label.text = str(unit_data.basehp)

func _on_button_pressed() -> void:
	on_selected.emit(self)

func change_health(amount: int):
	current_hp += amount
	
	# Guarantees that HP wont go below 0 or above max
	if current_hp >= max_hp:
		current_hp = max_hp
	elif current_hp <= 0:
		current_hp = 0
	
	# Save hero data
	if unit_data is HeroData:
		if not linked_status.is_empty():
			linked_status["current_hp"] = current_hp
			SignalBus.update_player_stats.emit(linked_status)
	
	if unit_data is EnemyData:
		health_bar.value = current_hp
		health_label.text = str(current_hp)
	
	# Hurt animation
	var tween = create_tween()
	tween.tween_property(texture, "modulate", Color(1,1,1,0.5), 0.1)
	tween.tween_property(texture, "modulate", Color(1,1,1,1), 0.1)

func change_mana(amount: int):
	current_mp += amount
	
	# Guarantees that MP wont go below 0 or above max
	if current_mp >= max_mp:
		current_mp = max_mp
	elif current_mp <= 0:
		current_mp = 0
	
	# Save hero data
	if unit_data is HeroData:
		if not linked_status.is_empty():
			linked_status["current_mp"] = current_mp
			SignalBus.update_player_stats.emit(linked_status)

func add_buff(buff: BuffData):
	if inflicted_buffs.has(buff):
		return false
	
	# Array of the attributes affected
	var inflicted_att = buff.attributes
	
	for att in inflicted_att:
		unit_data.attributes[att] += buff.value
	
	# Instatiates the scene
	var new_buff = afflict_scene.instantiate()
		
	# Add it to container
	afflict_container.add_child(new_buff)
			
	# Update it
	new_buff.set_data(buff)
	
	inflicted_buffs[buff] = buff.turns

func remove_buff(buff : BuffData):
	# Array of the attributes affected
	var inflicted_att = buff.attributes
	
	for att in inflicted_att:
		unit_data.attributes[att] -= buff.value
	
	inflicted_buffs.erase(buff)

func track_buff():
	for node in afflict_container.get_children():
		node.track()
	
	for afflict in inflicted_buffs.keys():
		inflicted_buffs[afflict] -= 1
		var remaining_turns = inflicted_buffs[afflict]
		
		if remaining_turns <= 0:
			remove_buff(afflict)
		
	
	is_turn = false

func _process(delta: float) -> void:
	if is_turn:
		track_buff()
