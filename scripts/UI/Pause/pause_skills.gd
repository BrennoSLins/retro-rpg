extends Control

# Packed Scene
var skill_scene = preload("uid://db3bvopudowj5")

# Current hero
var hero : HeroData

# Buttons
@onready var all: Button = $VBoxContainer/CategoryButtons/All
@onready var offensive: Button = $VBoxContainer/CategoryButtons/Offensive
@onready var recovery: Button = $VBoxContainer/CategoryButtons/Recovery
@onready var buff: Button = $VBoxContainer/CategoryButtons/Buff

# Container
@onready var skills_container: VBoxContainer = $VBoxContainer/ScrollContainer/SkillsContainer

func skills_instantiate():
	# Instantiates skills in info container
	for skill in hero.skills:
		var skillscene = skill_scene.instantiate()
		
		# Add to Vbox
		skills_container.add_child(skillscene)
		
		# Setup data
		skillscene.can_use = false
		skillscene.set_data(skill)

func clear():
	for node in skills_container.get_children():
		skills_container.remove_child(node)
		node.queue_free()

func _on_all_pressed() -> void:
	clear()
	
	for skill in hero.skills:
		var skillscene = skill_scene.instantiate()
		
		# Add to Vbox
		skills_container.add_child(skillscene)
		
		# Setup data
		skillscene.can_use = false
		skillscene.set_data(skill)

func _on_offensive_pressed() -> void:
	clear()
	for skill in hero.skills:
		if skill.behavior == Genum.ItemBehavior.DAMAGE:
			var skillscene = skill_scene.instantiate()
			
			# Add to Vbox
			skills_container.add_child(skillscene)
			
			# Setup data
			skillscene.can_use = false
			skillscene.set_data(skill)

func _on_recovery_pressed() -> void:
	clear()
	
	for skill in hero.skills:
		if skill.behavior == Genum.ItemBehavior.HEAL:
			var skillscene = skill_scene.instantiate()
			
			# Add to Vbox
			skills_container.add_child(skillscene)
			
			# Setup data
			skillscene.can_use = false
			skillscene.set_data(skill)

func _on_buff_pressed() -> void:
	clear()
	
	for skill in hero.skills:
		if skill.behavior == Genum.ItemBehavior.BUFF:
			var skillscene = skill_scene.instantiate()
			
			# Add to Vbox
			skills_container.add_child(skillscene)
			
			# Setup data
			skillscene.can_use = false
			skillscene.set_data(skill)
