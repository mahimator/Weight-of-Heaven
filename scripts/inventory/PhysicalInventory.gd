extends Node
class_name PhysicalInventory

## One visible carried object at a time. Collision is disabled while held and
## restored after dropping so held objects cannot activate floor puzzles.

@export_group("Attachment")
@export var hand_node_path: NodePath = NodePath("")

var _carried_object: PhysicalObject
var _original_parent: Node
var _original_transform: Transform3D
var _attach_marker: Node3D
var _saved_collision_layer: int = 1
var _saved_collision_mask: int = 1

func _ready() -> void:
	if hand_node_path != NodePath(""):
		_attach_marker = get_node_or_null(hand_node_path) as Node3D

func pick_up(obj: PhysicalObject) -> bool:
	if _carried_object or not is_instance_valid(obj) or not obj.is_available():
		return false

	_original_parent = obj.get_parent()
	_original_transform = obj.global_transform
	if obj is CollisionObject3D:
		var collision_object := obj as CollisionObject3D
		_saved_collision_layer = collision_object.collision_layer
		_saved_collision_mask = collision_object.collision_mask
		collision_object.set_deferred("collision_layer", 0)
		collision_object.set_deferred("collision_mask", 0)

	obj.reparent(self, true)
	if _attach_marker:
		obj.global_transform = _attach_marker.global_transform
	else:
		obj.global_transform = _owner_transform()

	_carried_object = obj
	obj._set_carried(true)
	EventBus.player_pickup.emit(obj.get_interaction_id())
	return true

func drop_at(transform: Transform3D = Transform3D.IDENTITY) -> bool:
	if not is_instance_valid(_carried_object):
		return false

	var obj := _carried_object
	var destination := transform
	if destination == Transform3D.IDENTITY:
		if _attach_marker:
			destination = _attach_marker.global_transform
		else:
			destination = _owner_transform()

	var parent := _original_parent
	if not is_instance_valid(parent):
		parent = get_tree().current_scene
	if not is_instance_valid(parent):
		return false

	obj.reparent(parent, true)
	obj.global_transform = destination
	obj._set_carried(false)

	if obj is CollisionObject3D:
		var collision_object := obj as CollisionObject3D
		collision_object.set_deferred("collision_layer", _saved_collision_layer)
		collision_object.set_deferred("collision_mask", _saved_collision_mask)

	if obj.persist_state and obj.object_id != "":
		SaveManager.set_object_state(obj.object_id, {
			"position": [obj.global_position.x, obj.global_position.y, obj.global_position.z],
			"rotation": [obj.global_rotation.x, obj.global_rotation.y, obj.global_rotation.z],
			"owner": "world"
		})

	EventBus.player_drop.emit(obj.get_interaction_id())
	_carried_object = null
	_original_parent = null
	return true

func drop() -> bool:
	if not _carried_object:
		return false
	var drop_transform := _attach_marker.global_transform if _attach_marker else _owner_transform()
	drop_transform.origin += -drop_transform.basis.z * 1.4
	return drop_at(drop_transform)

func get_carried_object() -> PhysicalObject:
	return _carried_object

func _owner_transform() -> Transform3D:
	var owner := get_parent() as Node3D
	return owner.global_transform if owner else global_transform

func is_carrying() -> bool:
	return is_instance_valid(_carried_object)

func rotate_carried(angle_degrees: float) -> void:
	if not is_instance_valid(_carried_object) or not _attach_marker:
		return
	_carried_object.global_rotate_object_local(Vector3.UP, deg_to_rad(angle_degrees))
	EventBus.state_changed.emit(_carried_object.get_interaction_id(), {
		"rotation_y": _carried_object.global_rotation.y
	})
