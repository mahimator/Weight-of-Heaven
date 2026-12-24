extends Area3D
class_name NPCInteraction

## NPCInteraction - triggers a dialogue scene when the player interacts.
##
## Place on an Area3D child of an NPC. When the player presses E while
## in range, the configured DialogueScene is started.

@export_group("Dialogue")
@export var dialogue_scene_id: String = ""
@export var npc_display_name: String = "NPC"

# --- Internal ---
var _player_in_range: bool = false
var _interactable: Interactable

var _dialogue_manager: DialogueManager

func _ready() -> void:
	_dialogue_manager = get_node("/root/DialogueManager")

	# Create an Interactable proxy so the detection system finds us
	var proxy = Interactable.new()
	proxy.interaction_id = "npc_%s" % dialogue_scene_id
	proxy.display_name = npc_display_name
	proxy.interaction_distance = 2.0
	proxy.require_line_of_sight = false
	proxy.available = true
	# Store as a script-local reference
	_interactable = proxy

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node) -> void:
	if body is CharacterBody3D:
		_player_in_range = true

func _on_body_exited(body: Node) -> void:
	if body is CharacterBody3D:
		_player_in_range = false

func interact() -> bool:
	if not _player_in_range:
		return false
	if dialogue_scene_id != "":
		_dialogue_manager.start_scene(dialogue_scene_id)
		return true
	return false
