extends Node3D
class_name InteractionDetector

## InteractionDetector - identifies interaction candidates via raycast and/or
## proximity area (SRS Section 7.1).
##
## The player interaction detector casts a ray from the camera and checks a
## proximity area around the player. It surfaces the best candidate and
## notifies the UI to show a contextual prompt. Device-agnostic.

@export_group("Detection")
@export var ray_length: float = 4.0
@export var proximity_radius: float = 2.5
@export var ray_collision_mask: int = 1

@export_group("Input Actions")
@export var action_interact: String = "interact"

var _current_candidate = null
var _proximity_area: Area3D
var _ray_from: Node3D
var _ray_direction: Node3D

var _candidates: Array = []

var _event_bus: EventBus

func _ready() -> void:
	_proximity_area = get_node_or_null("ProximityArea")
	_ray_from = get_node_or_null("..")
	_ray_direction = get_node_or_null("../CameraPivot/Camera3D")
	if not _ray_direction:
		_ray_direction = _ray_from  # fall back to the player if no camera

	if _proximity_area:
		_proximity_area.body_entered.connect(_on_body_entered)
		_proximity_area.body_exited.connect(_on_body_exited)

	_event_bus = get_node("/root/EventBus")

func _process(_delta: float) -> void:
	var candidate = _pick_best_candidate()
	if candidate != _current_candidate:
		if _current_candidate:
			_current_candidate._on_availability_changed(false)
			_event_bus.interaction_unavailable.emit(_current_candidate)
		_current_candidate = candidate
		if candidate:
			candidate._on_availability_changed(true)
			_event_bus.interaction_available.emit(candidate)

func _pick_best_candidate():
	var best = null
	var best_dist: float = 1e9

	var ray_hit = _raycast_interactable()
	if ray_hit:
		return ray_hit

	for cand in _candidates:
		if not cand.is_available():
			continue
		var d = global_position.distance_to(cand.global_position)
		if d < cand.get_interaction_distance() and d < best_dist:
			if cand.requires_line_of_sight() and not _has_line_of_sight(cand):
				continue
			best = cand
			best_dist = d

	return best

func _raycast_interactable():
	if not _ray_from:
		return null
	var space = get_viewport().get_world_3d().direct_space_state
	var from = _ray_from.global_position
	# Godot's local -Z is forward; cast from the camera/player looking forward.
	var dir = -_ray_direction.global_transform.basis.z
	var to = from + (dir * ray_length)
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.collision_mask = ray_collision_mask
	var result = space.intersect_ray(query)
	if result.has("collider"):
		var interactable = _find_interactable(result.collider)
		if interactable and interactable.is_available():
			var d = from.distance_to(interactable.global_position)
			if d <= interactable.get_interaction_distance():
				return interactable
	return null

func _find_interactable(node: Node):
	var cur: Node = node
	while cur:
		if cur is Interactable:
			return cur
		cur = cur.get_owner() or cur.get_parent()
	return null

func _has_line_of_sight(target: Interactable) -> bool:
	if not _ray_from:
		return true
	var space = get_viewport().get_world_3d().direct_space_state
	var from = _ray_from.global_position
	var to = target.global_position
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.collision_mask = ray_collision_mask
	var result = space.intersect_ray(query)
	return not result.has("collider")

func _on_body_entered(body: Node) -> void:
	var interactable = _find_interactable(body)
	if interactable and not _candidates.has(interactable):
		_candidates.append(interactable)

func _on_body_exited(body: Node) -> void:
	var interactable = _find_interactable(body)
	_candidates.erase(interactable)

func get_current_candidate():
	return _current_candidate

func interact_with_current() -> bool:
	if _current_candidate:
		var id = _current_candidate.get_interaction_id()
		_event_bus.interaction_started.emit(id)
		return _current_candidate.interact()
	return false
