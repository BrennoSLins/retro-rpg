extends Control

# Packed Scene
var skill_scene = preload("uid://db3bvopudowj5")

# Buttons
@onready var combat: Button = $"ButtonsAndHeroes/Party Members/ItemsPanel/VBoxContainer/CategoryButtons/Combat"
@onready var food: Button = $"ButtonsAndHeroes/Party Members/ItemsPanel/VBoxContainer/CategoryButtons/Food"
@onready var materials: Button = $"ButtonsAndHeroes/Party Members/ItemsPanel/VBoxContainer/CategoryButtons/Materials"
@onready var key_items: Button = $"ButtonsAndHeroes/Party Members/ItemsPanel/VBoxContainer/CategoryButtons/KeyItems"

# Container
@onready var items_container: VBoxContainer = $VBoxContainer/ScrollContainer/ItemsContainer

func item_instantiate():
	# Instantiates skills in info container
	for item in Player.inventory:
		var itemscene = skill_scene.instantiate()
		
		# Add to Vbox
		items_container.add_child(itemscene)
		
		# Setup data
		itemscene.can_use = false
		itemscene.set_data(item)

func clear():
	for node in items_container.get_children():
		items_container.remove_child(node)
		node.queue_free()

func _on_all_pressed() -> void:
	clear()
	# Instantiates skills in info container
	for item in Player.inventory:
		var itemscene = skill_scene.instantiate()
		
		# Add to Vbox
		items_container.add_child(itemscene)
		
		# Setup data
		itemscene.can_use = false
		itemscene.set_data(item)

func _on_combat_pressed() -> void:
	clear()
	
	for item in Player.inventory:
		if item.itemtype == Genum.ItemType.COMBAT_ITEM:
			var itemscene = skill_scene.instantiate()
			
			# Add to Vbox
			items_container.add_child(itemscene)
			
			# Setup data
			itemscene.can_use = false
			itemscene.set_data(item)

func _on_food_pressed() -> void:
	clear()
	
	for item in Player.inventory:
		if item.itemtype == Genum.ItemType.FOOD_ITEM:
			var itemscene = skill_scene.instantiate()
			
			# Add to Vbox
			items_container.add_child(itemscene)
			
			# Setup data
			itemscene.can_use = false
			itemscene.set_data(item)

func _on_materials_pressed() -> void:
	clear()
	
	for item in Player.inventory:
		if item.itemtype == Genum.ItemType.CRAFTING_MATERIAL:
			var itemscene = skill_scene.instantiate()
			
			# Add to Vbox
			items_container.add_child(itemscene)
			
			# Setup data
			itemscene.can_use = false
			itemscene.set_data(item)

func _on_key_items_pressed() -> void:
	clear()
	
	for item in Player.inventory:
		if item.itemtype == Genum.ItemType.KEY_ITEM:
			var itemscene = skill_scene.instantiate()
			
			# Add to Vbox
			items_container.add_child(itemscene)
			
			# Setup data
			itemscene.can_use = false
			itemscene.set_data(item)
