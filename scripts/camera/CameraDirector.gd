extends Node
class_name CameraDirector

## CameraDirector - priority-based dynamic camera system (SRS Section 6).
##
## Systems request a profile; the director resolves conflicts by priority and
## transitions smoothly. Requests are cancellable and restore the previous
## valid profile. Cinematic overrides cannot permanently corrupt player state.
##
## Profiles are data-driven: distance, height, shoulder offset, FOV,
## transition duration, collision behavior, target tracking.
##
## Initial profiles:
##   exploration, inspection, interaction, dialogue, combat, traversal, cinematic

@export_group("Profiles")
@export var exploration: Dictionary = {
	"distance": 3.5, "height": 1.0, "shoulder_offset": 0.6, "fov": 65.0,
	"transition": 0.4, "collision": true, "tracking": "smooth"
}
@export var inspection: Dictionary = {
	"distance": 2.2, "height": 0.6, "shoulder_offset": 0.2, "fov": 55.0,
	"transition": 0.6, "collision": true, "tracking": "locked"
}
@export var interaction: Dictionary = {
	"distance": 2.0, "height": 0.8, "shoulder_offset": 0.3, "fov": 60.0,
	"transition": 0.5, "collision": true, "tracking": "object"
}
@export var dialogue: Dictionary = {
	"distance": 2.8, "height": 0.7, "shoulder_offset": 0.4, "fov": 60.0,
	"transition": 0.6, "collision": true, "tracking": "character"
}
@export var combat: Dictionary = {
	"distance": 4.5, "height": 1.2, "shoulder_offset": 0.8, "fov": 70.0,
	"transition": 0.3, "collision": true, "tracking": "target"
}
@export var traversal: Dictionary = {
	"distance": 4.0, "height": 1.5, "shoulder_offset": 0.5, "fov": 70.0,
	"transition": 0.5, "collision": true, "tracking": "authored"
}
@export var cinematic: Dictionary = {
	"distance": 5.0, "height": 2.0, "shoulder_offset": 0.0, "fov": 55.0,
	"transition": 1.0, "collision": false, "tracking": "scripted"
}

@export_group("References")
@export var camera_path: NodePath = NodePath("Camera3D")

var _event_bus: EventBus
var _game_manager: GameManager

# --- Internal ---
var _active_profile_name: String = "exploration"
var _active_profile: Dictionary = {}
var _target_position: Vector3 = Vector3(0, 2, -4)
var _target_look_at: Vector3 = Vector3(0, 1, 0)
var _current_position: Vector3 = Vector3(0, 2, -4)
var _current_look_at: Vector3 = Vector3(0, 1, 0)

var _request_stack: Array = []
var _next_cookie: int = 0

var _target_node: Node3D = null
var _camera_node: Camera3D = null

var _is_cinematic_override: bool = false

func _ready() -> void:
	_camera_node = get_node_or_null(camera_path)
	if not _camera_node:
		push_error("CameraDirector: Camera3D not found at %s" % camera_path)
	_event_bus = get_node("/root/EventBus")
	_game_manager = get_node("/root/GameManager")
	_apply_profile("exploration", true, -1.0)

## Request a camera profile. Higher priority wins. Returns a cookie to cancel.
func request_profile(profile_name: String, priority: int = 0, transition_duration: float = -1.0, target: Node3D = null) -> int:
	var cookie = _next_cookie
	_next_cookie += 1

	_request_stack = _request_stack.filter(func(r): return r["cookie"] != cookie)

	var profile = _get_profile_dict(profile_name)
	var dur: float
	if transition_duration >= 0:
		dur = transition_duration
	else:
		dur = profile.get("transition", 0.4)

	_request_stack.append({
		"name": profile_name,
		"profile": profile,
		"priority": priority,
		"transition": dur,
		"cookie": cookie,
		"target": target
	})
	_request_stack.sort_custom(func(a, b): return a["priority"] > b["priority"])

	_apply_request_stack()
	return cookie

## Cancel a previously issued request by cookie.
func cancel_request(cookie: int) -> void:
	var before = _request_stack.size()
	_request_stack = _request_stack.filter(func(r): return r["cookie"] != cookie)
	if _request_stack.size() != before:
		_apply_request_stack()

## Release the top request.
func release_top() -> void:
	if _request_stack.size() > 0:
		_request_stack.pop_back()
		_apply_request_stack()

## Enter a cinematic override (takes highest priority).
func enter_cinematic(profile_name: String = "cinematic", transition_duration: float = 1.0, target: Node3D = null) -> int:
	_is_cinematic_override = true
	return request_profile(profile_name, 1000, transition_duration, target)

## Exit cinematic override, restoring previous valid profile.
func exit_cinematic(cookie: int) -> void:
	cancel_request(cookie)
	_is_cinematic_override = false
	_apply_request_stack()

func _process(_delta: float) -> void:
	if _transition_timer() > 0:
		_apply_transition(_delta)

	var target = _resolve_target()
	if target:
		_look_at_target(target)

func _physics_process(_delta: float) -> void:
	_update_camera()

var _transition_start_time: float = 0.0
var _transition_duration: float = 0.0

func _transition_timer() -> float:
	if _transition_duration <= 0:
		return 0.0
	var elapsed = Time.get_ticks_msec() / 1000.0 - _transition_start_time
	var remaining = _transition_duration - elapsed
	return clamp(remaining, 0.0, _transition_duration)

func _apply_transition(_delta: float) -> void:
	var t: float
	if _transition_duration > 0:
		t = 1.0 - (_transition_timer() / _transition_duration)
	else:
		t = 1.0
	t = _ease(t)
	_current_position = _current_position.lerp(_target_position, t)
	_current_look_at = _current_look_at.lerp(_target_look_at, t)
	_update_camera()

func _apply_request_stack() -> void:
	if _request_stack.size() == 0:
		_apply_profile("exploration", true, -1.0)
		return

	var top = _request_stack[0]
	var profile_name = top["name"]
	if profile_name == _active_profile_name and not _is_cinematic_override:
		_target_node = top["target"]
		return

	_apply_profile(profile_name, false, top["transition"])
	_active_profile_name = profile_name
	_target_node = top["target"]

	_event_bus.camera_profile_requested.emit(profile_name, top["priority"], top["transition"])

func _apply_profile(name: String, immediate: bool = false, duration: float = -1.0) -> void:
	var profile = _get_profile_dict(name)
	if profile == null:
		push_warning("CameraDirector: unknown profile %s" % name)
		return

	_active_profile = profile.duplicate()
	var dur: float
	if duration >= 0:
		dur = duration
	else:
		dur = profile.get("transition", 0.4)
	_transition_duration = dur
	_transition_start_time = Time.get_ticks_msec() / 1000.0

	var target = _resolve_target()
	if target:
		_compute_camera_target(profile, target)

	if immediate:
		_current_position = _target_position
		_current_look_at = _target_look_at
		_update_camera()

func _get_profile_dict(name: String) -> Dictionary:
	match name:
		"exploration": return exploration
		"inspection": return inspection
		"interaction": return interaction
		"dialogue": return dialogue
		"combat": return combat
		"traversal": return traversal
		"cinematic": return cinematic
		_: return {}

func _resolve_target() -> Node3D:
	if _target_node:
		return _target_node
	var player = _game_manager.get_player()
	if player:
		return player
	# Fallback: find a player node directly in the scene (for MVP greybox).
	var root = get_tree().get_root()
	if root:
		var found = root.find_child("Player", true, false)
		if found is CharacterBody3D:
			return found
	return null

func _compute_camera_target(profile: Dictionary, target: Node3D) -> void:
	var distance = profile.get("distance", 3.5)
	var height = profile.get("height", 1.0)
	var shoulder = profile.get("shoulder_offset", 0.0)

	var target_pos = target.global_position
	var look_at = target_pos + Vector3(0, height, 0)

	var basis = Basis.IDENTITY
	if target is Node3D:
		basis = target.global_transform.basis

	var back = -basis.z
	var up = Vector3.UP
	var right = basis.x

	var offset = back * distance + up * height + right * shoulder
	_target_position = target_pos + offset
	_target_look_at = look_at

func _update_camera() -> void:
	if not _camera_node:
		return
	_camera_node.global_position = _current_position
	_camera_node.look_at(_current_look_at, Vector3.UP)

	var fov = _active_profile.get("fov", 65.0)
	_camera_node.fov = fov

	if _active_profile.get("collision", true):
		_camera_collision_correction(_current_position, _target_look_at)

func _camera_collision_correction(desired: Vector3, look_at: Vector3) -> void:
	if not _camera_node:
		return
	var space = get_viewport().get_world_3d().direct_space_state
	var from = look_at
	var to = desired
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_node_or_null("..")]
	var result = space.intersect_ray(query)
	if result.has("collider"):
		var hit = result.position
		var normal = result.normal
		_camera_node.global_position = hit + normal * 0.15

func _look_at_target(target: Node3D) -> void:
	var tracking = _active_profile.get("tracking", "smooth")
	if tracking in ["smooth", "character", "dialogue"]:
		var direction = (target.global_position - _current_position).normalized()
		direction.y = 0
		if direction.length() > 0.001:
			var angle = atan2(direction.x, direction.z)
			_camera_node.rotation = Vector3(_camera_node.rotation.x, angle, _camera_node.rotation.z)

func _ease(t: float) -> float:
	return t * t * (3.0 - 2.0 * t)
