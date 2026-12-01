extends Node2D

@export_file("*.tscn") var scene_path: String

@export var spawn : Vector2
@export_enum("Camp", "Select", "SimpleChange") var type: int

@onready var interactable: Area2D = $Interactable
@onready var world: Node = $"../../../World"
var cantleave_dialog : DialogData = preload("uid://cw4nwmg16f1ir")

func _ready() -> void:
	interactable.interact = _on_interact
	
	

func _on_interact():
	# Handles type
	match type:
		0:
			return
		1:
			SignalBus.scenario_screen.emit()
			return
		2:
			SignalBus.scene_transition.emit(scene_path, spawn)
			return
	
	
