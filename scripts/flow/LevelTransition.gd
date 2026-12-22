extends Node3D
class_name LevelTransition

## LevelTransition - trigger area that advances to the next level.
##
## Placed at the end of a level. When the player enters, triggers
## GameFlowManager.advance_to_next_level().

@export_group("Transition")
@export var next_level_id: String = ""  # if empty, uses GameFlowManager's next
@export var require_flag: String = ""   # narrative flag required to pass
@export var block_message: String = "The way forward is not yet open."

# --- Internal ---
var _triggered: bool = false

func _ready() -> void:
	var area = get_node_or_null("Area")
	if area:
		area.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if _triggered:
		return
	if body is not CharacterBody3D:
		return

	# Check requirement
	if require_flag != "" and not NarrativeFlags.is_set(require_flag):
		# Show block message (could emit to UI)
		push_warning("LevelTransition: blocked - %s" % block_message)
		return

	_triggered = true

	var next_level = null
	if next_level_id != "":
		# Find the level by ID
		var all = GameFlowManager.get_current_level()  # placeholder - we need full list
		# Use GameFlowManager directly
		GameFlowManager.advance_to_next_level()
	else:
		GameFlowManager.advance_to_next_level()

