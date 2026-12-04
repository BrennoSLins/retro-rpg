extends RefCounted
class_name TurnManager

var battle_state : Genum.BattleState
var battle_ui : Control

signal advance_index(amount: int)
signal start_player_turn()
signal start_enemy_phase()

var current_hero_index: int = 0
var active_hero_units: Array[BattleUnit] = []
var active_enemy_units: Array[BattleUnit] = []

func set_data(hero_units: Array[BattleUnit], enemy_units: Array[BattleUnit]):
	hero_units = active_hero_units
	enemy_units = active_enemy_units
	
func advance_turn():
	# Check if enemies are alive
	if active_enemy_units.size() == 0:
		SignalBus.battle_result.emit(true)
		return
	
	# Check if all heroes moved
	battle_ui.show_arrow(active_hero_units[current_hero_index], false)
	current_hero_index += 1
	
	if current_hero_index >= active_hero_units.size():
		advance_index.emit(0)
		SignalBus.change_battlestate.emit(Genum.BattleState.ENEMY_TURN)
		start_enemy_phase.emit()
		return
	
	advance_index.emit(current_hero_index)
	
	SignalBus.change_battlestate.emit(Genum.BattleState.PLAYER_TURN)
	start_player_turn.emit()

func end_enemy_turn():
	current_hero_index = 0
	if active_hero_units.size() > 0:
		start_player_turn.emit()
		SignalBus.change_battlestate.emit(Genum.BattleState.PLAYER_TURN)
	else: 
		SignalBus.battle_result.emit(false)
