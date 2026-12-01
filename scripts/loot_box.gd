extends Node2D

@onready var interactable: Area2D = $Interactable
@export var loot_table : Array[ItemData]
var loot_dialog : Array[DialogData]



func _ready() -> void:
	interactable.interact = _on_interact
	loot_dialog.append(preload("uid://c2dlmwo0fflsg"))
	
func _on_interact():
	# Dialog for looted box
	if interactable.interact_name == "looted_box":
		loot_dialog[0].text = "Tá vazio."
		SignalBus.dialog_call.emit(loot_dialog)
		return
	
	# Selects item from loot table
	var item_found = loot_table.pick_random()
	
	# Doesnt add to inventory if its trash
	if item_found.name == "Trash":
		loot_dialog[0].text = "Tinha só lixo aqui."
		interactable.interact_name = "looted_box"
		SignalBus.dialog_call.emit(loot_dialog)
		return
	
	# Make the box looted
	interactable.interact_name = "looted_box"
	
	# Appends to player inventory
	Player.inventory.append(item_found)
	
	# Sets dialog text and emits signal
	loot_dialog[0].text = "Tinha um " + item_found.name + " aqui."
		
	# Calls dialog
	SignalBus.dialog_call.emit(loot_dialog)
	
	
	
	
