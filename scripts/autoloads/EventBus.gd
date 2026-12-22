extends Node
class_name EventBus

## EventBus - typed signal hub for loose coupling between systems.
##
## Systems request services and publish state changes through signals here.
## No system should reach into another system's private implementation;
## communicate via these signals instead.

# --- Player ---
signal player_moved(position: Vector3)
signal player_interacted()
signal player_pickup(object_id: String)
signal player_drop(object_id: String)
signal player_place(object_id: String, transform: Transform3D)

# --- Interaction ---
signal interaction_available(interactable: Node)
signal interaction_unavailable(interactable: Node)
signal interaction_started(interaction_id: String)
signal interaction_completed(interaction_id: String)

# --- Camera ---
signal camera_profile_requested(profile_name: String, priority: int, transition_duration: float)
signal camera_profile_released(profile_name: String)
signal camera_override_entered(profile_name: String)
signal camera_override_exited(profile_name: String)

# --- Save / persistence ---
signal save_requested()
signal save_completed(slot: String)
signal load_requested(slot: String)
signal load_completed()
signal state_changed(entity_id: String, new_state: Variant)

# --- Puzzle ---
signal puzzle_activated(puzzle_id: String)
signal puzzle_completed(puzzle_id: String)
signal puzzle_reset(puzzle_id: String)
signal puzzle_component_state_changed(component_id: String, state: Variant)

# --- Narrative ---
signal narrative_flag_set(flag_id: String, value: Variant)
signal dialogue_scene_started(scene_id: String)
signal dialogue_scene_ended(scene_id: String)

# --- Audio ---
signal audio_play(event_name: String, position: Vector3)

# --- Lifecycle ---
signal game_paused(paused: bool)
signal scene_loaded(scene_path: String)

func _ready() -> void:
	pass

