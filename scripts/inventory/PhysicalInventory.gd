extends Node
class_name PhysicalInventory

## PhysicalInventory - carried-object management (SRS Section 8).
##
## The inventory is not a grid-based RPG inventory. Categories:
##   1. Carried objects: held or visibly attached to the protagonist.
##   2. Quest objects: important objects used in progression.
##   3. Recorded discoveries: journal entries (no physical carriage).
##
## For ordinary held objects, use a controlled attachment transform rather
## than unrestricted rigid-body simulation (SRS Section 7.3).

@export_group("Attachment")
@export var hand_node_path: NodePath = NodePath("")

var _carried_object: PhysicalObject = null
var _original_parent: Node = null
var _original_transform: Transform3D
var _attach_marker: Node3D = null

var _event_bus: EventBus
var _save_manager: SaveManager

func _ready() -> void:
	if hand_node_path != NodePath(""):
		var node = get_node_or_null(hand_node_path)
		if node is Node3D:
			_attach_marker = node
	_event_bus = get_node("/root/EventBus")
	_save_manager = get_node("/root/SaveManager")

func pick_up(obj: PhysicalObject) -> bool:
	if _carried_object:
		push_warning("PhysicalInventory: already carrying %s" % _carried_object.interaction_id)
		return false
	if not obj or not obj.is_available():
		return false

	_original_parent = obj.get_parent()
	_original_transform = obj.global_transform

	if _original_parent:
		_original_parent.remove_child(obj)
	add_child(obj)

	if _attach_marker:
		obj.global_transform = _attach_marker.global_transform
	else:
		var owner = get_owner() or get_parent()
		if owner is Node3D:
			obj.global_position = owner.global_position

	_carried_object = obj
	_event_bus.player_pickup.emit(obj.get_interaction_id())
	obj._set_carried(true)
	return true

func drop_at(transform: Transform3D = Transform3D.IDENTITY) -> bool:
	if not _carried_object:
		return false
	var obj = _carried_object

	if transform == Transform3D.IDENTITY:
		transform = _attach_marker.global_transform if _attach_marker else _owner_transform()

	obj.global_transform = transform
	remove_child(obj)

	var scene = get_tree().get_current_scene()
	if _original_parent:
		_original_parent.add_child(obj)
	elif scene:
		scene.add_child(obj)

	_event_bus.player_drop.emit(obj.get_interaction_id())
	obj._set_carried(false)

	if obj.persist_state and obj.object_id != "":
		_save_manager.set_object_state(obj.object_id, {
			"position": [obj.global_position.x, obj.global_position.y, obj.global_position.z],
			"rotation": [obj.global_rotation.x, obj.global_rotation.y, obj.global_rotation.z],
			"owner": "world"
		})

	_carried_object = null
	_original_parent = null
	return true

func drop() -> bool:
	if not _carried_object or not _attach_marker:
		return false
	var forward = -_attach_marker.global_transform.basis.z
	var drop_pos = _attach_marker.global_position + forward * 1.5
	return drop_at(Transform3D(Basis.IDENTITY, drop_pos))

func get_carried_object() -> PhysicalObject:
	return _carried_object

func _owner_transform() -> Transform3D:
	var owner = get_owner() or get_parent()
	if owner is Node3D:
		return owner.global_transform
	return Transform3D.IDENTITY

func is_carrying() -> bool:
	return _carried_object != null

func rotate_carried(angle_deg: float) -> void:
	if not _carried_object or not _attach_marker:
		return
	_carried_object.global_rotate_object_local(Vector3.UP, deg_to_rad(angle_deg))
	_event_bus.state_changed.emit(_carried_object.get_interaction_id(), {
		"rotation_y": _carried_object.global_rotation.y
	})
