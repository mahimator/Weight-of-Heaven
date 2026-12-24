extends Node
class_name PuzzleManager

## PuzzleManager - tracks puzzle state and emits completion events (SRS Section 9).
##
## Puzzles are assembled from reusable components and data definitions. The
## manager holds state per puzzle_id and emits state changes; the narrative
## system decides what those changes mean (no hard-coded dialogue here).

@export_group("Persistence")
@export var persist_puzzles: bool = true

var _puzzle_states: Dictionary = {}

var _save_manager: SaveManager
var _event_bus: EventBus

func _ready() -> void:
	_save_manager = get_node("/root/SaveManager")
	_event_bus = get_node("/root/EventBus")
	if persist_puzzles:
		var saved = _save_manager.save_data.get("puzzles", {})
		if typeof(saved) == TYPE_DICTIONARY:
			for key in saved:
				_puzzle_states[key] = saved[key]

func set_component_state(puzzle_id: String, component_id: String, state: Variant) -> void:
	var state_dict = _puzzle_states.get(puzzle_id, {})
	if typeof(state_dict) != TYPE_DICTIONARY:
		state_dict = {}
	state_dict[component_id] = state
	_puzzle_states[puzzle_id] = state_dict
	_event_bus.puzzle_component_state_changed.emit(component_id, state)
	_save_manager.set_puzzle_state(puzzle_id, state_dict)

func get_component_state(puzzle_id: String, component_id: String, default: Variant = null) -> Variant:
	var state_dict = _puzzle_states.get(puzzle_id, {})
	return state_dict.get(component_id, default)

func complete_puzzle(puzzle_id: String) -> void:
	var state = _puzzle_states.get(puzzle_id, {})
	if typeof(state) != TYPE_DICTIONARY:
		state = {}
	state["completed"] = true
	_puzzle_states[puzzle_id] = state
	_save_manager.set_puzzle_state(puzzle_id, state)
	_event_bus.puzzle_completed.emit(puzzle_id)

func reset_puzzle(puzzle_id: String) -> void:
	_puzzle_states[puzzle_id] = {}
	_save_manager.set_puzzle_state(puzzle_id, {})
	_event_bus.puzzle_reset.emit(puzzle_id)

func is_complete(puzzle_id: String) -> bool:
	var state = _puzzle_states.get(puzzle_id, {})
	if typeof(state) != TYPE_DICTIONARY:
		return false
	return state.get("completed", false)
