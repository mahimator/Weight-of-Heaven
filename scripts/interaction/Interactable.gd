extends Node3D
class_name Interactable

## Interactable - base class for all interactable objects (SRS Section 7.1).
##
## Every interactable exposes a common contract:
##   - Stable interaction ID
##   - Display name / contextual prompt
##   - Valid interaction distance
##   - Optional visibility / line-of-sight requirement
##   - Availability conditions
##   - Interaction method (inspect, pickup, carry, drop, rotate, place, operate, read, give/receive)
##   - Optional inspection description
##   - Optional state-change event

@export_group("Interaction Contract")
@export var interaction_id: String = ""
@export var display_name: String = "Interactable"
@export var interaction_distance: float = 2.0
@export var require_line_of_sight: bool = false
@export var available: bool = true

@export_group("Interaction Type")
@export var interaction_method: String = "inspect"
@export var inspection_description: String = ""

@export_group("Persistence")
@export var persist_state: bool = true
@export var object_id: String = ""

func _on_interact() -> bool:
	push_warning("Interactable %s: _on_interact not overridden" % interaction_id)
	return false

func _get_availability() -> bool:
	return available

func _on_availability_changed(_available: bool) -> void:
	pass

func get_interaction_id() -> String:
	return interaction_id if interaction_id != "" else object_id

func get_display_name() -> String:
	return display_name

func get_interaction_distance() -> float:
	return interaction_distance

func requires_line_of_sight() -> bool:
	return require_line_of_sight

func is_available() -> bool:
	return _get_availability()

func interact() -> bool:
	if not is_available():
		return false
	var handled = _on_interact()
	if handled:
		EventBus.interaction_completed.emit(get_interaction_id())
		if persist_state and object_id != "":
			SaveManager.set_object_state(object_id, _get_persist_state())
		return true
	return false

func _get_persist_state() -> Dictionary:
	return {"available": available}

func restore_state(state: Dictionary) -> void:
	available = state.get("available", true)

func _get_interaction_method() -> String:
	return interaction_method

