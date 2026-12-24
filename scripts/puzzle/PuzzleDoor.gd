extends StaticBody3D
class_name PuzzleDoor

## PuzzleDoor - opens when its puzzle is complete (SRS Section 9).
##
## Listens to PuzzleManager for puzzle_completed on its puzzle_id and slides
## open. Emits an environmental event for narrative/audio consumers.

@export_group("Door")
@export var puzzle_id: String = ""
@export var open_distance: float = 3.0
@export var open_speed: float = 3.0
@export var axis: Vector3 = Vector3(0, 1, 0)

var _original_position: Vector3
var _target_position: Vector3
var _is_open: bool = false

var _puzzle_manager: PuzzleManager
var _event_bus: EventBus

func _ready() -> void:
	_original_position = global_position
	_target_position = _original_position + axis.normalized() * open_distance

	_puzzle_manager = get_node("/root/PuzzleManager")
	_event_bus = get_node("/root/EventBus")

	_puzzle_manager.puzzle_completed.connect(_on_puzzle_completed)
	_puzzle_manager.puzzle_reset.connect(_on_puzzle_reset)

	if _puzzle_manager.is_complete(puzzle_id):
		_is_open = true

func _on_puzzle_completed(completed_id: String) -> void:
	if completed_id == puzzle_id:
		_is_open = true
		_event_bus.state_changed.emit(puzzle_id + "_door", "open")

func _on_puzzle_reset(reset_id: String) -> void:
	if reset_id == puzzle_id:
		_is_open = false

func _process(delta: float) -> void:
	var target: Vector3
	if _is_open:
		target = _target_position
	else:
		target = _original_position
	global_position = global_position.lerp(target, open_speed * delta)
