extends Node3D
class_name InteractionDetector

## Selects the interactable under the camera reticle, with a proximity fallback.

@export_group("Detection")
@export var ray_length: float = 6.0
@export var proximity_radius: float = 2.75
@export_flags_3d_physics var ray_collision_mask: int = 1

@export_group("References")
@export var camera_path: NodePath = NodePath("../CameraPivot/Camera3D")

var _current_candidate: Interactable
var _proximity_area: Area3D
var _camera: Camera3D
var _candidates: Array[Interactable] = []

func _ready() -> void:
	_proximity_area = get_node_or_null("ProximityArea") as Area3D
	_camera = get_node_or_null(camera_path) as Camera3D
	if not _camera:
		_camera = get_viewport().get_camera_3d()

	if _proximity_area:
		_proximity_area.body_entered.connect(_on_body_entered)
		_proximity_area.body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if not is_instance_valid(_camera):
		_camera = get_viewport().get_camera_3d()

	var candidate := _pick_best_candidate()
	if candidate == _current_candidate:
		return

	if is_instance_valid(_current_candidate):
		_current_candidate._on_availability_changed(false)
		EventBus.interaction_unavailable.emit(_current_candidate)

	_current_candidate = candidate
	if is_instance_valid(_current_candidate):
		_current_candidate._on_availability_changed(true)
		EventBus.interaction_available.emit(_current_candidate)

func _pick_best_candidate() -> Interactable:
	var ray_hit := _raycast_interactable()
	if ray_hit:
		return ray_hit

	var best: Interactable
	var best_distance := INF
	for candidate in _candidates:
		if not is_instance_valid(candidate) or not candidate.is_available():
			continue
		var distance := global_position.distance_to(candidate.global_position)
		if distance < candidate.get_interaction_distance() and distance < best_distance:
			if candidate.requires_line_of_sight() and not _has_line_of_sight(candidate):
				continue
			best = candidate
			best_distance = distance
	return best

func _raycast_interactable() -> Interactable:
	if not is_instance_valid(_camera):
		return null

	var viewport_size := get_viewport().get_visible_rect().size
	var screen_center := viewport_size * 0.5
	var ray_origin := _camera.project_ray_origin(screen_center)
	var ray_direction := _camera.project_ray_normal(screen_center)
	var query := PhysicsRayQueryParameters3D.create(ray_origin, ray_origin + ray_direction * ray_length)
	query.collision_mask = ray_collision_mask
	query.collide_with_areas = false
	var player := get_parent()
	if player is CollisionObject3D:
		query.exclude = [player.get_rid()]

	var result := get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		return null

	var interactable := _find_interactable(result.get("collider"))
	if interactable and interactable.is_available():
		if global_position.distance_to(interactable.global_position) <= interactable.get_interaction_distance():
			return interactable
	return null

func _find_interactable(node: Node) -> Interactable:
	var current := node
	while current:
		if current is Interactable:
			return current as Interactable
		current = current.get_parent()
	return null

func _has_line_of_sight(target: Interactable) -> bool:
	if not is_instance_valid(_camera):
		return true
	var origin := _camera.global_position
	var destination := target.global_position
	var query := PhysicsRayQueryParameters3D.create(origin, destination)
	var player := get_parent()
	if player is CollisionObject3D:
		query.exclude = [player.get_rid()]
	var result := get_world_3d().direct_space_state.intersect_ray(query)
	if result.is_empty():
		return true
	return _find_interactable(result.get("collider")) == target

func _on_body_entered(body: Node3D) -> void:
	var candidate := _find_interactable(body)
	if candidate and not _candidates.has(candidate):
		_candidates.append(candidate)

func _on_body_exited(body: Node3D) -> void:
	var candidate := _find_interactable(body)
	if candidate:
		_candidates.erase(candidate)

func get_current_candidate() -> Interactable:
	return _current_candidate

func interact_with_current() -> bool:
	if not is_instance_valid(_current_candidate):
		return false
	var interaction_id := _current_candidate.get_interaction_id()
	EventBus.interaction_started.emit(interaction_id)
	return _current_candidate.interact()
