extends Area3D
class_name PressurePlate

## PressurePlate - pressure / weight puzzle component (SRS Section 9.2).
##
## A pressure plate that registers when a PhysicalObject (or the player)
## stands on it. Reports component state to PuzzleManager.
##
## Detection polls overlapping bodies each frame so it works for objects
## moved by transform (carried) as well as physics bodies.

@export_group("Pressure Plate")
@export var puzzle_id: String = ""
@export var component_id: String = ""
@export var required_object_id: String = ""
@export var accept_player_weight: bool = false
@export var depression_distance: float = 0.15

var _pressed: bool = false
var _original_position: Vector3
var _mesh: MeshInstance3D

var _puzzle_manager: PuzzleManager

func _ready() -> void:
	_original_position = global_position
	_mesh = get_node_or_null("Mesh")

	_puzzle_manager = get_node("/root/PuzzleManager")

	if puzzle_id != "" and component_id != "":
		_puzzle_manager.set_component_state(puzzle_id, component_id, false)

func _process(_delta: float) -> void:
	var satisfy = false
	for body in get_overlapping_bodies():
		if accept_player_weight and body is CharacterBody3D:
			satisfy = true
		if required_object_id != "":
			var phys: Node = body
			while phys:
				if phys is PhysicalObject and phys.object_id == required_object_id:
					satisfy = true
					break
				phys = phys.get_owner() or phys.get_parent()

	if satisfy and not _pressed:
		_press()
	elif not satisfy and _pressed:
		_release()

func _press() -> void:
	_pressed = true
	if _mesh:
		_mesh.global_position = _original_position - Vector3(0, depression_distance, 0)
	_puzzle_manager.set_component_state(puzzle_id, component_id, true)

func _release() -> void:
	_pressed = false
	if _mesh:
		_mesh.global_position = _original_position
	_puzzle_manager.set_component_state(puzzle_id, component_id, false)

func is_pressed() -> bool:
	return _pressed

func reset() -> void:
	_pressed = false
	global_position = _original_position
	if _mesh:
		_mesh.global_position = _original_position
	if puzzle_id != "" and component_id != "":
		_puzzle_manager.set_component_state(puzzle_id, component_id, false)
