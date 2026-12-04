extends Control

@onready var afflict_texture: TextureRect = $AfflictTexture
@onready var turns_label: Label = $TurnsLabel
var remaining_turns : int

var buff_data : BuffData

func set_data(buff: BuffData):
	afflict_texture.texture = buff.sprite
	remaining_turns = buff.turns
	turns_label.text = str(remaining_turns)

func track():
	remaining_turns -= 1
	turns_label.text = str(remaining_turns)
	if remaining_turns <= 0:
		queue_free()
