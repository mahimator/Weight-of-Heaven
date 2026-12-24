extends Node3D
class_name LevelTransition

## LevelTransition - trigger area that advances to the next level.
##
## Placed at the end of a level. When the player enters, triggers
## GameFlowManager.advance_to_next_level().

@export_group("Transition")
@export var next_level_id: String = ""  # specific level ID to load
@export var require_flag: String = ""   # narrative flag required to pass
@export var block_message: String = "The way forward is not yet open."

# --- Internal ---
var _triggered: bool = false
var _area: Area3D

var _narrative_flags: NarrativeFlags
var _game_flow_manager: GameFlowManager

func _ready() -> void:
	_narrative_flags = get_node("/root/NarrativeFlags")
	_game_flow_manager = get_node("/root/GameFlowManager")
	_area = get_node_or_null("Area")
	if _area:
		_area.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if _triggered:
		return
	if body is not CharacterBody3D:
		return

	# Check requirement flag
	if require_flag != "" and not _narrative_flags.is_set(require_flag):
		push_warning("LevelTransition: blocked - %s" % block_message)
		return

	_triggered = true

	if next_level_id != "":
		_game_flow_manager.load_level_by_id(next_level_id)
	else:
		_game_flow_manager.advance_to_next_level()
