extends Interactable
class_name StatefulInteractable

## Small reusable world interaction for observation flags and puzzle triggers.
## A locked interaction remains visible and explains what the player is missing.

enum Action {
	SET_NARRATIVE_FLAG,
	COMPLETE_PUZZLE
}

@export_group("State Action")
@export var action: Action = Action.SET_NARRATIVE_FLAG
@export var set_flag: String = ""
@export var puzzle_to_complete: String = ""
@export var required_flag: String = ""
@export var blocked_display_name: String = "There is something to examine first."

func get_display_name() -> String:
	if not required_flag.is_empty() and not bool(SaveManager.get_narrative_flag(required_flag, false)):
		return blocked_display_name
	return super.get_display_name()

func _get_availability() -> bool:
	if not available:
		return false
	if action == Action.SET_NARRATIVE_FLAG and not set_flag.is_empty():
		if bool(SaveManager.get_narrative_flag(set_flag, false)):
			return false
	if action == Action.COMPLETE_PUZZLE and not puzzle_to_complete.is_empty():
		if PuzzleManager.is_complete(puzzle_to_complete):
			return false
	return true

func _on_interact() -> bool:
	if not required_flag.is_empty() and not bool(SaveManager.get_narrative_flag(required_flag, false)):
		EventBus.audio_play.emit("interaction_blocked", global_position)
		return false

	match action:
		Action.SET_NARRATIVE_FLAG:
			if set_flag.is_empty():
				push_warning("StatefulInteractable '%s' has no set_flag." % interaction_id)
				return false
			SaveManager.set_narrative_flag(set_flag, true)
			EventBus.audio_play.emit("observation_recorded", global_position)
			return true
		Action.COMPLETE_PUZZLE:
			if puzzle_to_complete.is_empty():
				push_warning("StatefulInteractable '%s' has no puzzle_to_complete." % interaction_id)
				return false
			PuzzleManager.complete_puzzle(puzzle_to_complete)
			EventBus.audio_play.emit("mechanism_activated", global_position)
			return true
	return false
