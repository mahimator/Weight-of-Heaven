extends Interactable
class_name DialogueInteractable

## Starts a short authored dialogue excerpt through the scene's DialogueUI.

@export var dialogue_scene_id: String = ""
@export_multiline var dialogue_script: String = ""

func _on_interact() -> bool:
	var dialogue_ui := get_tree().get_first_node_in_group("dialogue_ui") as DialogueUI
	if not dialogue_ui:
		push_warning("DialogueInteractable '%s': no DialogueUI is present." % interaction_id)
		return false
	if not dialogue_ui.start_dialogue(dialogue_scene_id, dialogue_script):
		return false
	return true
