extends Control

@onready var party_members: HBoxContainer = $"ButtonsAndHeroes/Party Members"
@onready var gold_label: Label = $"ButtonsAndHeroes/Button Containers/Gold/Label"

# Blueprints
var card_scene = preload("uid://cnjawhcgtdoni")

var is_choosing : bool = false
enum options {
	NONE,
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

# Panel variables
@onready var item_panel: PanelContainer = $"ButtonsAndHeroes/Party Members/ItemsPanel"
@onready var skills_panel: PanelContainer = $"ButtonsAndHeroes/Party Members/SkillsPanel"
@onready var status_panel: PanelContainer = $"ButtonsAndHeroes/Party Members/StatusPanel"


signal hero_selected(hero: HeroData, button)


func _ready() -> void:
	gold_label.text = str(Player.gold)
	plant_cards()

func plant_cards():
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

func reset():
	for node in party_members.get_children():
		node.visible = true
		
		if node is PanelContainer:
			node.clear()
			node.visible = false
		else:
			node.queue_free()
	plant_cards()

func selected_card(hero: HeroData, card: Control):
	is_choosing = false
	
	match selected_option:
		options.EQUIP: 
			return
		
		options.SKILLS: 
			cards_visibility(card, false)
			skills_panel.visible = true
			skills_panel.hero = hero
			skills_panel.skills_instantiate()
		
		options.ITEMS: # Items
			cards_visibility(card, false)
			item_panel.visible = true
			item_panel.item_instantiate()
		
		options.STATUS: 
			cards_visibility(card, false)
			status_panel.visible = true
			status_panel.set_data(hero)


func cards_visibility(card: Control, can_see: bool):
	for cards:Control in party_members.get_children():
		if cards != card:
			cards.visible = can_see

func _on_equip_toggled(toggled_on: bool) -> void:
	skills.disabled = toggled_on
	items.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.EQUIP
	
	if toggled_on == false:
		selected_option = options.NONE
		reset()

func _on_skills_toggled(toggled_on: bool) -> void:
	equip.disabled = toggled_on
	items.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.SKILLS
	
	if toggled_on == false:
		selected_option = options.NONE
		reset()

func _on_items_toggled(toggled_on: bool) -> void:
	equip.disabled = toggled_on
	skills.disabled = toggled_on
	status.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.ITEMS
	
	if toggled_on == false:
		selected_option = options.NONE
		reset()

func _on_status_toggled(toggled_on: bool) -> void:
	skills.disabled = toggled_on
	items.disabled = toggled_on
	equip.disabled = toggled_on
	is_choosing = toggled_on
	
	selected_option = options.STATUS
	
	if toggled_on == false:
		selected_option = options.NONE
		reset()

func _on_leave_pressed() -> void:
	get_tree().paused = false
	queue_free()
