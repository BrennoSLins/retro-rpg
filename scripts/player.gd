extends CharacterBody2D

@export var NORMAL_SPEED : float = 80.0
@export var SPRINT_SPEED : float = 120.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var party : Array[HeroData]

var hp: int
var party_status : Array = []
@export var inventory : Array[ItemData] = []
var gold : int = 0

var can_move : bool = true
var on_menu : bool = false

# Game state variables
var mission_completed : bool = false

func _ready():
	#Appends Rapheal
	party.append(preload("uid://yljkm2ht7y8w"))
	#Appends Zagreus
	party.append(preload("uid://res50yns2mc7"))
	#Appends Linky
	party.append(preload("uid://csg83k2bqwaot"))
	#Appends Katty
	party.append(preload("uid://c4ifpo8td22g3"))
	
	#Loop through and build active party
	for hero in party:
		#Creates dictionary to track real-time stats
		var status = {
			"data": hero,
			"name": hero.name,
			"max_hp": hero.basehp,
			"current_hp": hero.basehp,
			"max_mp": hero.basemp,
			"current_mp": hero.basemp,
			"skills": hero.skills,
			
		}
		
		party_status.append(status)


func _physics_process(_delta: float) -> void:
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if can_move:
		var SPEED
		if Input.is_action_pressed("sprint"):
			SPEED = SPRINT_SPEED
		else:
			SPEED = NORMAL_SPEED
			
		var direction := Input.get_vector("moveleft", "moveright", "moveup", "movedown")
		velocity = direction * SPEED
		
	if Input.is_action_pressed("cancel"):
		if not on_menu:
			SignalBus.call_pause_screen.emit()
	
	move_and_slide()
