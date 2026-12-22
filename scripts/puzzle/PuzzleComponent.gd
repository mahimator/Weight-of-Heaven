extends Node3D
class_name PuzzleComponent

## PuzzleComponent - base for reusable puzzle components (SRS Section 9).
##
## Supported families: find-and-activate, rotate-and-align, weight/pressure,
## sequence activation, light redirection, symbol/pattern arrangement,
## multi-stage mechanism.

@export_group("Puzzle")
@export var puzzle_id: String = ""
@export var component_id: String = ""
@export var required_state: Variant = true
@export var auto_complete_puzzle: bool = false

@export_group("Activation")
@export var active_on_start: bool = false

var _state: Variant = null

func _ready() -> void:
	_state = active_on_start
	if puzzle_id != "" and component_id != "":
		PuzzleManager.set_component_state(puzzle_id, component_id, _state)

func set_active(active: bool) -> void:
	_state = active
	if puzzle_id != "" and component_id != "":
		PuzzleManager.set_component_state(puzzle_id, component_id, _state)
	if auto_complete_puzzle and _state == required_state and puzzle_id != "":
		PuzzleManager.complete_puzzle(puzzle_id)

func toggle() -> void:
	set_active(not _state)

func get_state() -> Variant:
	return _state

func is_satisfied() -> bool:
	return _state == required_state

func mark_satisfied() -> void:
	set_active(true)

func reset() -> void:
	_state = active_on_start
	if puzzle_id != "" and component_id != "":
		PuzzleManager.set_component_state(puzzle_id, component_id, _state)

