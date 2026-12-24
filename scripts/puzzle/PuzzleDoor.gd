extends AnimatableBody3D
class_name PuzzleDoor

## Slides the physical door clear when its associated puzzle is completed.

@export_group("Door")
@export var puzzle_id: String = ""
@export var open_distance: float = 3.0
@export var open_speed: float = 3.0
@export var axis: Vector3 = Vector3(0.0, 1.0, 0.0)

var _closed_position: Vector3
var _open_position: Vector3
var _is_open: bool = false

func _ready() -> void:
	_closed_position = global_position
	_open_position = _closed_position + axis.normalized() * open_distance
	EventBus.puzzle_completed.connect(_on_puzzle_completed)
	EventBus.puzzle_reset.connect(_on_puzzle_reset)
	_is_open = PuzzleManager.is_complete(puzzle_id)

func _exit_tree() -> void:
	if EventBus.puzzle_completed.is_connected(_on_puzzle_completed):
		EventBus.puzzle_completed.disconnect(_on_puzzle_completed)
	if EventBus.puzzle_reset.is_connected(_on_puzzle_reset):
		EventBus.puzzle_reset.disconnect(_on_puzzle_reset)

func _on_puzzle_completed(completed_id: String) -> void:
	if completed_id == puzzle_id:
		_is_open = true
		EventBus.state_changed.emit(puzzle_id + "_door", "open")

func _on_puzzle_reset(reset_id: String) -> void:
	if reset_id == puzzle_id:
		_is_open = false

func _physics_process(delta: float) -> void:
	var target := _open_position if _is_open else _closed_position
	global_position = global_position.move_toward(target, open_speed * delta)
