extends Node
class_name CameraDirector

## Third-person orbit camera. Profiles remain available for future authored
## framing, while the default exploration camera follows the player pivot.

@export var camera_path: NodePath = NodePath("../Camera3D")
@export var mouse_sensitivity: float = 0.12
@export var min_pitch_degrees: float = -35.0
@export var max_pitch_degrees: float = 18.0
@export var collision_padding: float = 0.18

@export var exploration: Dictionary = {
	"distance": 3.7, "height": 0.45, "shoulder_offset": 0.55, "fov": 65.0, "transition": 0.35
}
@export var inspection: Dictionary = {
	"distance": 2.2, "height": 0.35, "shoulder_offset": 0.15, "fov": 55.0, "transition": 0.4
}
@export var interaction: Dictionary = {
	"distance": 2.4, "height": 0.35, "shoulder_offset": 0.25, "fov": 60.0, "transition": 0.35
}
@export var dialogue: Dictionary = {
	"distance": 3.0, "height": 0.4, "shoulder_offset": 0.0, "fov": 60.0, "transition": 0.5
}
@export var combat: Dictionary = {
	"distance": 4.6, "height": 0.8, "shoulder_offset": 0.7, "fov": 70.0, "transition": 0.25
}
@export var traversal: Dictionary = {
	"distance": 4.1, "height": 0.8, "shoulder_offset": 0.35, "fov": 68.0, "transition": 0.4
}
@export var cinematic: Dictionary = {
	"distance": 5.0, "height": 1.0, "shoulder_offset": 0.0, "fov": 55.0, "transition": 0.8
}

var _camera: Camera3D
var _pivot: Node3D
var _pitch: float = -10.0
var _active_profile_name: String = "exploration"
var _active_profile: Dictionary = {}
var _requests: Array[Dictionary] = []
var _next_cookie: int = 1
var _desired_local_position: Vector3 = Vector3(0.55, 0.45, 3.7)

func _ready() -> void:
	_pivot = get_parent() as Node3D
	_camera = get_node_or_null(camera_path) as Camera3D
	if not _camera or not _pivot:
		push_error("CameraDirector: camera or pivot is missing.")
		return

	_camera.make_current()
	_camera.rotation.x = deg_to_rad(_pitch)
	_apply_profile("exploration", true)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_pivot.rotation.y -= event.relative.x * mouse_sensitivity * 0.01
		_pitch = clampf(_pitch - event.relative.y * mouse_sensitivity * 0.01, min_pitch_degrees, max_pitch_degrees)
		_camera.rotation.x = deg_to_rad(_pitch)

func _physics_process(_delta: float) -> void:
	_correct_camera_collision()

func request_profile(profile_name: String, priority: int = 0, transition_duration: float = -1.0, target: Node3D = null) -> int:
	var profile := _get_profile(profile_name)
	if profile.is_empty():
		push_warning("CameraDirector: unknown profile '%s'." % profile_name)
		return -1

	var cookie := _next_cookie
	_next_cookie += 1
	_requests.append({
		"name": profile_name,
		"priority": priority,
		"duration": transition_duration if transition_duration >= 0.0 else float(profile.get("transition", 0.35)),
		"target": target,
		"cookie": cookie
	})
	_requests.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return int(a["priority"]) > int(b["priority"]))
	_apply_top_request()
	return cookie

func cancel_request(cookie: int) -> void:
	for i in range(_requests.size() - 1, -1, -1):
		if int(_requests[i]["cookie"]) == cookie:
			_requests.remove_at(i)
	_apply_top_request()

func release_top() -> void:
	if not _requests.is_empty():
		_requests.remove_at(0)
	_apply_top_request()

func enter_cinematic(profile_name: String = "cinematic", transition_duration: float = 0.8, target: Node3D = null) -> int:
	return request_profile(profile_name, 1000, transition_duration, target)

func exit_cinematic(cookie: int) -> void:
	cancel_request(cookie)

func _apply_top_request() -> void:
	if _requests.is_empty():
		_apply_profile("exploration")
		return
	_apply_profile(String(_requests[0]["name"]), false, float(_requests[0]["duration"]))

func _apply_profile(profile_name: String, immediate: bool = false, duration: float = -1.0) -> void:
	var profile := _get_profile(profile_name)
	if profile.is_empty() or not _camera:
		return

	_active_profile_name = profile_name
	_active_profile = profile.duplicate()
	_desired_local_position = Vector3(
		float(profile.get("shoulder_offset", 0.0)),
		float(profile.get("height", 0.45)),
		float(profile.get("distance", 3.7))
	)
	_camera.fov = float(profile.get("fov", 65.0))

	var tween_duration := duration if duration >= 0.0 else float(profile.get("transition", 0.35))
	var tween := create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	if immediate or tween_duration <= 0.0:
		_camera.position = _desired_local_position
	else:
		tween.tween_property(_camera, "position", _desired_local_position, tween_duration)

func _get_profile(profile_name: String) -> Dictionary:
	match profile_name:
		"exploration": return exploration
		"inspection": return inspection
		"interaction": return interaction
		"dialogue": return dialogue
		"combat": return combat
		"traversal": return traversal
		"cinematic": return cinematic
		_: return {}

func _correct_camera_collision() -> void:
	if not _camera or not _pivot:
		return
	var origin := _pivot.global_position + Vector3.UP * 0.35
	var desired := _camera.global_position
	var query := PhysicsRayQueryParameters3D.create(origin, desired)
	var player := _pivot.get_parent()
	if player is CollisionObject3D:
		query.exclude = [player.get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		_camera.position = _desired_local_position
	else:
		var safe_point: Vector3 = hit.position + hit.normal * collision_padding
		_camera.global_position = safe_point
