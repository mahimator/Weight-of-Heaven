extends CharacterBody3D
class_name PlayerController

## Grounded third-person controller with camera-relative movement and
## explicit physical-object controls.

@export_group("Movement")
@export var walk_speed: float = 3.5
@export var run_speed: float = 5.8
@export var acceleration: float = 12.0
@export var deceleration: float = 16.0
@export var jump_velocity: float = 5.0
@export var crouch_speed: float = 1.9
@export var gravity: float = -24.0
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
@export var action_drop: String = "drop_carried"
@export var action_rotate_left: String = "rotate_left"
@export var action_rotate_right: String = "rotate_right"

@export_group("Camera and Visual")
@export var camera_pivot: Node3D
@export var visual_root_path: NodePath = NodePath("VisualRoot")
@export var turn_speed: float = 12.0

@export_group("Crouch")
@export var stand_height: float = 1.8
@export var crouch_height: float = 1.12

var is_grounded: bool = false
var is_crouching: bool = false
var is_running: bool = false
var current_speed: float = 0.0

var _input_vector: Vector2 = Vector2.ZERO
var _jump_requested: bool = false
var _visual_root: Node3D

@onready var _interaction_detector: InteractionDetector = get_node_or_null("InteractionDetector")
@onready var _inventory: PhysicalInventory = get_node_or_null("PhysicalInventory")

func _ready() -> void:
	_visual_root = get_node_or_null(visual_root_path) as Node3D
	if Engine.has_singleton("GameManager") or get_node_or_null("/root/GameManager"):
		GameManager.register_player(self)

func _exit_tree() -> void:
	if get_node_or_null("/root/GameManager"):
		GameManager.unregister_player(self)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(action_jump):
		_jump_requested = true
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed(action_crouch):
		_toggle_crouch()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed(action_interact):
		interact()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed(action_drop):
		if _inventory:
			_inventory.drop()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed(action_rotate_left):
		_rotate_carried(-15.0)
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed(action_rotate_right):
		_rotate_carried(15.0)
		get_viewport().set_input_as_handled()

func _physics_process(delta: float) -> void:
	_input_vector = Input.get_vector(
		action_move_left,
		action_move_right,
		action_move_forward,
		action_move_back
	)
	is_running = Input.is_action_pressed(action_run) and _input_vector.length_squared() > 0.01
	is_grounded = is_on_floor()

	var wish_direction := Vector3.ZERO
	if camera_pivot:
		var forward := -camera_pivot.global_transform.basis.z
		var right := camera_pivot.global_transform.basis.x
		forward.y = 0.0
		right.y = 0.0
		forward = forward.normalized()
		right = right.normalized()
		wish_direction = (forward * -_input_vector.y + right * _input_vector.x).normalized()
	else:
		wish_direction = Vector3(_input_vector.x, 0.0, -_input_vector.y).normalized()

	var target_speed := walk_speed
	if is_crouching:
		target_speed = crouch_speed
	elif is_running:
		target_speed = run_speed

	var target_horizontal := wish_direction * target_speed
	var horizontal := Vector3(velocity.x, 0.0, velocity.z)
	var rate := acceleration if wish_direction.length_squared() > 0.001 else deceleration
	horizontal = horizontal.move_toward(target_horizontal, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.z

	if not is_grounded:
		velocity.y += gravity * delta
	elif velocity.y < 0.0:
		velocity.y = -0.5

	if _jump_requested and is_grounded and not is_crouching:
		velocity.y = jump_velocity
	_jump_requested = false

	if wish_direction.length_squared() > 0.001 and _visual_root:
		var target_yaw := atan2(-wish_direction.x, -wish_direction.z)
		_visual_root.rotation.y = lerp_angle(_visual_root.rotation.y, target_yaw, turn_speed * delta)

	move_and_slide()
	current_speed = Vector2(velocity.x, velocity.z).length()
	is_grounded = is_on_floor()
	EventBus.player_moved.emit(global_position)

func _toggle_crouch() -> void:
	is_crouching = not is_crouching
	var shape_node := get_node_or_null("CollisionShape3D") as CollisionShape3D
	if shape_node and shape_node.shape is CapsuleShape3D:
		var capsule := shape_node.shape as CapsuleShape3D
		capsule.height = crouch_height if is_crouching else stand_height
		shape_node.position.y = -(stand_height - crouch_height) * 0.5 if is_crouching else 0.0

func _rotate_carried(amount: float) -> void:
	if not _inventory:
		return
	var carried := _inventory.get_carried_object()
	if carried:
		carried.spin_y(amount)

func interact() -> bool:
	return _interaction_detector.interact_with_current() if _interaction_detector else false
