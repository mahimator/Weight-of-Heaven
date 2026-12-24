extends Node3D
class_name PuzzleGate

## PuzzleGate - completes a puzzle when all its required components are
## satisfied. Keeps PuzzleManager free of per-puzzle wiring.

@export_group("Puzzle")
@export var puzzle_id: String = ""

@export_group("Components")
@export var plate_a: PressurePlate
@export var plate_b: PressurePlate
@export var plate_c: PressurePlate

@export_group("Target")
@export var door: PuzzleDoor

var _checked: bool = false

var _puzzle_manager: PuzzleManager

func _ready() -> void:
	_puzzle_manager = get_node("/root/PuzzleManager")

func _process(_delta: float) -> void:
	if _checked:
		return
	if _all_pressed():
		_puzzle_manager.complete_puzzle(puzzle_id)
		_checked = true

func _all_pressed() -> bool:
	if not plate_a or not plate_b or not plate_c:
		return false
	return plate_a.is_pressed() and plate_b.is_pressed() and plate_c.is_pressed()
