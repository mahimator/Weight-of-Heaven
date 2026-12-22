extends Node

## PuzzleManager - tracks puzzle state and emits completion events (SRS Section 9).
##
## Puzzles are assembled from reusable components and data definitions. The
## manager holds state per puzzle_id and emits state changes; the narrative
## system decides what those changes mean (no hard-coded dialogue here).

@export_group("Persistence")
@export var persist_puzzles: bool = true

var _puzzle_states: Dictionary = {}

func _ready() -> void:
	if persist_puzzles:
		var saved = SaveManager.save_data.get("puzzles", {})
		if typeof(saved) == TYPE_DICTIONARY:
			for key in saved:
				_puzzle_states[key] = saved[key]

func restore_from_save(states: Dictionary) -> void:
	_puzzle_states = states.duplicate(true)
	for puzzle_id in _puzzle_states:
		if is_complete(String(puzzle_id)):
			EventBus.puzzle_completed.emit(String(puzzle_id))

func set_component_state(puzzle_id: String, component_id: String, state: Variant) -> void:
	var state_dict = _puzzle_states.get(puzzle_id, {})
	if typeof(state_dict) != TYPE_DICTIONARY:
		state_dict = {}
	state_dict[component_id] = state
	_puzzle_states[puzzle_id] = state_dict
	EventBus.puzzle_component_state_changed.emit(component_id, state)
	SaveManager.set_puzzle_state(puzzle_id, state_dict)

func get_component_state(puzzle_id: String, component_id: String, default: Variant = null) -> Variant:
	var state_dict = _puzzle_states.get(puzzle_id, {})
	return state_dict.get(component_id, default)

func complete_puzzle(puzzle_id: String) -> void:
	var state = _puzzle_states.get(puzzle_id, {})
	if typeof(state) != TYPE_DICTIONARY:
		state = {}
	state["completed"] = true
	_puzzle_states[puzzle_id] = state
	SaveManager.set_puzzle_state(puzzle_id, state)
	EventBus.puzzle_completed.emit(puzzle_id)

func reset_puzzle(puzzle_id: String) -> void:
	_puzzle_states[puzzle_id] = {}
	SaveManager.set_puzzle_state(puzzle_id, {})
	EventBus.puzzle_reset.emit(puzzle_id)

func is_complete(puzzle_id: String) -> bool:
	var state = _puzzle_states.get(puzzle_id, {})
	if typeof(state) != TYPE_DICTIONARY:
		return false
	return state.get("completed", false)

