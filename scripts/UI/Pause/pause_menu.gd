extends Control

@onready var party_members: HBoxContainer = $"ButtonsAndHeroes/Party Members"

# Blueprints
var card_scene = preload("uid://cnjawhcgtdoni")
var skill_scene = preload("uid://db3bvopudowj5")

var is_choosing : bool = false
enum options {
	EQUIP,
	SKILLS,
	ITEMS,
	STATUS
}
var selected_option : options

# Buttons variables
@onready var equip: Button = $"ButtonsAndHeroes/Button Containers/Equip"
@onready var skills: Button = $"ButtonsAndHeroes/Button Containers/Skills"
@onready var items: Button = $"ButtonsAndHeroes/Button Containers/Items"
@onready var status: Button = $"ButtonsAndHeroes/Button Containers/Status"
@onready var leave: Button = $"ButtonsAndHeroes/Button Containers/Leave"

# Info container variables
@onready var info_container: PanelContainer = $"ButtonsAndHeroes/Party Members/InfoContainer"
@onready var info_vbox: VBoxContainer = $"ButtonsAndHeroes/Party Members/InfoContainer/VBoxContainer"
@onready var button_containers: VBoxContainer = $"ButtonsAndHeroes/Button Containers"

signal hero_selected(hero: HeroData, button)


func _ready() -> void:
	for hero in Player.party:
		var hero_status : Dictionary = {}
		
		# Checks for hero status
		for status in Player.party_status:
			if hero.name == status["name"]:
				hero_status = status
		
		# Instantiates card
		var scene = card_scene.instantiate()
		
		# Adds to HBox
		party_members.add_child(scene)
		
		# Sets card data
		scene.set_data(hero, hero_status)
		
	
	hero_selected.connect(selected_card)


func selected_card(hero: HeroData, card: Control):
	match selected_option:
		0: # Equip
			return
		1: # Skills
			cards_visibility(card, false)
		2: # Items
			cards_visibility(card, false)
			skills_instantiate()
		3: # Status
			cards_visibility(card, false)

func skills_instantiate():
	# Instantiates skills in info container
	for item in Player.inventory:
		var itemscene = skill_scene.instantiate()
		
		# Add to Vbox
		info_vbox.add_child(itemscene)
		
		# Setup data
		itemscene.can_use = false
		itemscene.set_data(item)
		


func cards_visibility(card: Control, can_see: bool):
	for cards:Control in party_members.get_children():
		if cards != card:
			cards.visible = can_see
			print(cards)
			print(can_see)
	
	info_container.visible = !can_see



func _on_equip_toggled(toggled_on: bool) -> void:
	skills.disabled = toggled_on
	items.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.EQUIP
	


func _on_skills_toggled(toggled_on: bool) -> void:
	equip.disabled = toggled_on
	items.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.SKILLS

func _on_items_toggled(toggled_on: bool) -> void:
	equip.disabled = toggled_on
	skills.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.ITEMS


func _on_status_toggled(toggled_on: bool) -> void:
	skills.disabled = toggled_on
	items.disabled = toggled_on
	equip.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.STATUS

func _on_leave_pressed() -> void:
	get_tree().paused = false
	queue_free()
