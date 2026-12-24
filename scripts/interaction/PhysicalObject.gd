extends Interactable
class_name PhysicalObject

## PhysicalObject - pickup / carry / rotate / place / drop (SRS Section 7.3).
##
## A physical object the player can carry. Uses a controlled attachment
## transform when carried, and settles predictably when dropped.

@export_group("Physical Object")
@export var mass: float = 1.0
@export var can_rotate: bool = true
@export var snap_to_surface: bool = true
@export var placement_snap_distance: float = 0.05

var _carried: bool = false
var _placement_snap_points: Array = []

var _event_bus: EventBus
var _save_manager: SaveManager
var _game_manager: GameManager

func _ready() -> void:
	_event_bus = get_node("/root/EventBus")
	_save_manager = get_node("/root/SaveManager")
	_game_manager = get_node("/root/GameManager")
	if not get_node_or_null("CollisionShape3D"):
		push_warning("PhysicalObject %s: no CollisionShape3D; raycast may not hit" % interaction_id)

func _on_interact() -> bool:
	var inventory = _get_inventory()
	if not inventory:
		push_warning("PhysicalObject %s: no PhysicalInventory found on player" % interaction_id)
		return false

	if not _carried:
		return inventory.pick_up(self)
	else:
		return inventory.drop()

func _set_carried(carried: bool) -> void:
	_carried = carried

func is_carried() -> bool:
	return _carried

func spin_y(angle_deg: float) -> void:
	if can_rotate and _carried:
		var inventory = _get_inventory()
		if inventory:
			inventory.rotate_carried(angle_deg)

func try_snap_to_placement() -> bool:
	if not _placement_snap_points:
		return false
	var best: Node3D = null
	var best_d: float = 1e9
	for sp in _placement_snap_points:
		var d = global_position.distance_to(sp.global_position)
		if d < best_d and d < placement_snap_distance:
			best_d = d
			best = sp
	if best:
		global_transform = best.global_transform
		return true
	return false

func _get_inventory() -> PhysicalInventory:
	var player = _game_manager.get_player()
	if player:
		return player.get_node_or_null("PhysicalInventory")
	return null

func interact() -> bool:
	if not is_available():
		return false
	var handled = _on_interact()
	if handled:
		_event_bus.interaction_completed.emit(get_interaction_id())
		if persist_state and object_id != "":
			_save_manager.set_object_state(object_id, _get_persist_state())
		return true
	return false

func _get_persist_state() -> Dictionary:
	return {"available": available}

func restore_state(state: Dictionary) -> void:
	available = state.get("available", true)

func _get_interaction_method() -> String:
	return interaction_method
