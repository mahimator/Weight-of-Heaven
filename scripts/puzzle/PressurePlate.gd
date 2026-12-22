extends Area3D
class_name PressurePlate

## Registers only its assigned physical object, or player weight when enabled.

@export_group("Pressure Plate")
@export var puzzle_id: String = ""
@export var component_id: String = ""
@export var required_object_id: String = ""
@export var accept_player_weight: bool = false
@export var depression_distance: float = 0.08
@export var mesh_path: NodePath = NodePath("Mesh")

var _pressed: bool = false
var _mesh: MeshInstance3D
var _original_mesh_position: Vector3

func _ready() -> void:
	_mesh = get_node_or_null(mesh_path) as MeshInstance3D
	if not _mesh:
		var mesh_nodes := find_children("*", "MeshInstance3D", true, false)
		if not mesh_nodes.is_empty():
			_mesh = mesh_nodes[0] as MeshInstance3D
	if _mesh:
		_original_mesh_position = _mesh.position

	if not puzzle_id.is_empty() and not component_id.is_empty():
		PuzzleManager.set_component_state(puzzle_id, component_id, false)

func _process(_delta: float) -> void:
	var satisfied := false
	for body in get_overlapping_bodies():
		if accept_player_weight and body is CharacterBody3D:
			satisfied = true
			break
		if body is PhysicalObject:
			var physical := body as PhysicalObject
			if required_object_id.is_empty() or physical.object_id == required_object_id:
				satisfied = true
				break

	if satisfied and not _pressed:
		_set_pressed(true)
	elif not satisfied and _pressed:
		_set_pressed(false)

func _set_pressed(value: bool) -> void:
	_pressed = value
	if _mesh:
		_mesh.position = _original_mesh_position + Vector3(0.0, -depression_distance if value else 0.0, 0.0)
	if not puzzle_id.is_empty() and not component_id.is_empty():
		PuzzleManager.set_component_state(puzzle_id, component_id, value)

func is_pressed() -> bool:
	return _pressed

func reset() -> void:
	_set_pressed(false)
