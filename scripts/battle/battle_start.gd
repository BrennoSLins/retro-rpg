extends Node2D

@onready var interactable: Area2D = $Interactable
@export var enemy_data : Array[EnemyData]
@export_group("Special Options")
@export var is_special : bool
@export var combat_bgm : String

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact():
	interactable.is_interactable = false
	
	AudioManager.is_combatbgm_playing.emit(true)
	SignalBus.encounter_started.emit(enemy_data)
	if is_special:
		AudioManager.bgm_play.emit(combat_bgm)
	self.queue_free()
