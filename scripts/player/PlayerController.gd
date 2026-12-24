extends CharacterBody3D
class_name PlayerController

## PlayerController - primary protagonist movement.
##
## Capabilities (SRS Section 5):
##   - Walk and run
##   - Camera-relative directional movement
##   - Jumping
##   - Crouching
##   - Ground detection and stable slope handling
##   - Animation blending for locomotion
##   - Sensible collision handling in narrow spaces
##
## Movement is deliberate and grounded; acceleration/deceleration/turn response
## are tuned together. No unrestricted parkour.

@export_group("Movement")
@export var walk_speed: float = 3.5
@export var run_speed: float = 6.0
@export var acceleration: float = 8.0
@export var deceleration: float = 10.0
@export var jump_velocity: float = 5.5
@export var crouch_speed: float = 2.0
@export var gravity: float = -25.0
@export var max_slope_angle: float = 45.0

@export_group("Input Actions")
@export var action_move_forward: String = "move_forward"
@export var action_move_back: String = "move_back"
@export var action_move_left: String = "move_left"
@export var action_move_right: String = "move_right"
@export var action_run: String = "sprint"
@export var action_jump: String = "jump"
@export var action_crouch: String = "crouch"
@export var action_interact: String = "interact"

@export_group("Camera Reference")
@export var camera_pivot: Node3D  # the camera's pivot / root; used for camera-relative input

@onready var _interaction_detector: InteractionDetector = get_node_or_null("InteractionDetector")
@onready var _event_bus: EventBus = get_node("/root/EventBus")

# --- Internal state ---
var is_grounded: bool = false
var is_crouching: bool = false
var is_running: bool = false
var current_speed: float = 0.0

var _input_vector: Vector2 = Vector2.ZERO
var _jump_requested: bool = false

@export var stand_height: float = 1.8
@export var crouch_height: float = 1.1

func _ready() -> void:
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and not event.echo:
			if Input.is_action_just_pressed(action_jump):
				_jump_requested = true
			if Input.is_action_just_pressed(action_crouch):
				_toggle_crouch()

	if Input.is_action_just_pressed(action_interact):
		if _interaction_detector:
			_interaction_detector.interact_with_current()

func _physics_process(delta: float) -> void:
	_read_input()

	is_grounded = is_on_floor()
	var target_velocity = _calculate_target_velocity()

	# Frame-rate-independent acceleration / deceleration.
	var accel = acceleration
	if target_velocity == Vector3.ZERO:
		accel = deceleration
	velocity = velocity.move_toward(target_velocity, accel * delta)

	if not is_grounded:
		velocity.y += gravity * delta

	if is_grounded and velocity.y < 0:
		velocity.y = -4.0  # stick to ground

	if _jump_requested and is_grounded:
		velocity.y = jump_velocity
		_jump_requested = false

	move_and_slide()
	current_speed = velocity.length()

	_event_bus.player_moved.emit(global_position)

func _read_input() -> void:
	_input_vector = Vector2(
		Input.get_action_strength(action_move_right) - Input.get_action_strength(action_move_left),
		Input.get_action_strength(action_move_back) - Input.get_action_strength(action_move_forward)
	)
	_input_vector = _input_vector.clamp(Vector2(-1, -1), Vector2(1, 1))
	is_running = Input.is_action_pressed(action_run)

func _calculate_target_velocity() -> Vector3:
	var forward: float = _input_vector.y
	var right: float = _input_vector.x
	var wish_dir: Vector3 = Vector3.ZERO

	if camera_pivot:
		var cam_forward = -camera_pivot.global_transform.basis.z
		var cam_right = camera_pivot.global_transform.basis.x
		cam_forward.y = 0
		cam_right.y = 0
		cam_forward = cam_forward.normalized()
		cam_right = cam_right.normalized()
		wish_dir = (cam_forward * forward + cam_right * right).normalized()
	else:
		wish_dir = Vector3(right, 0, forward).normalized()

	var speed: float
	if is_crouching:
		speed = crouch_speed
	elif is_running:
		speed = run_speed
	else:
		speed = walk_speed

	if wish_dir.length() < 0.01:
		return Vector3.ZERO

	var target = wish_dir * speed

	if is_grounded and is_on_floor():
		var floor_normal = get_floor_normal()
		if floor_normal.angle_to(Vector3.UP) > deg_to_rad(max_slope_angle):
			target = target.slide(floor_normal)

	return target

func _toggle_crouch() -> void:
	is_crouching = !is_crouching
	var shape = get_node_or_null("CollisionShape3D")
	if shape is CollisionShape3D:
		var capsule = shape.shape
		if capsule is CapsuleShape3D:
			capsule.height = crouch_height if is_crouching else stand_height
			var offset = Vector3(0, (stand_height - crouch_height) / 2.0, 0) if is_crouching else Vector3.ZERO
			shape.position = offset

func interact() -> void:
	if _interaction_detector:
		_interaction_detector.interact_with_current()
