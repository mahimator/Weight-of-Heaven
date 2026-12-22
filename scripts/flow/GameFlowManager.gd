extends Node
class_name GameFlowManager

## GameFlowManager - orchestrates game progression through realms.
##
## Manages the sequence of 15 level containers across three realms:
##   PRO-01 Prologue → INF-01..INF-07 Inferno → PUR-01..PUR-03 Purgatorio →
##   PAR-01..PAR-03 Paradiso → END-FALL / END-EMBRACE
##
## Tracks realm completion and ending eligibility.

signal realm_changed(previous: String, current: String)
signal realm_completed(realm: String)
signal game_ended(ending: String)  # "fall" or "embrace"

# --- Level sequence (from Level Design §4) ---
var _level_sequence: Array = [
	{"id": "PRO-01", "realm": "prologue", "scene": "res://scenes/levels/PRO-01.tscn"},
	{"id": "INF-01", "realm": "inferno", "scene": "res://scenes/levels/INF-01.tscn"},
	{"id": "INF-02", "realm": "inferno", "scene": "res://scenes/levels/INF-02.tscn"},
	{"id": "INF-03", "realm": "inferno", "scene": "res://scenes/levels/INF-03.tscn"},
	{"id": "INF-04", "realm": "inferno", "scene": "res://scenes/levels/INF-04.tscn"},
	{"id": "INF-05", "realm": "inferno", "scene": "res://scenes/levels/INF-05.tscn"},
	{"id": "INF-06", "realm": "inferno", "scene": "res://scenes/levels/INF-06.tscn"},
	{"id": "INF-07", "realm": "inferno", "scene": "res://scenes/levels/INF-07.tscn"},
	{"id": "PUR-01", "realm": "purgatorio", "scene": "res://scenes/levels/PUR-01.tscn"},
	{"id": "PUR-02", "realm": "purgatorio", "scene": "res://scenes/levels/PUR-02.tscn"},
	{"id": "PUR-03", "realm": "purgatorio", "scene": "res://scenes/levels/PUR-03.tscn"},
	{"id": "PAR-01", "realm": "paradiso", "scene": "res://scenes/levels/PAR-01.tscn"},
	{"id": "PAR-02", "realm": "paradiso", "scene": "res://scenes/levels/PAR-02.tscn"},
	{"id": "PAR-03", "realm": "paradiso", "scene": "res://scenes/levels/PAR-03.tscn"},
]

var _current_level_index: int = -1
var _current_realm: String = ""
var _realms_completed: Array = []

func _ready() -> void:
	# Check for saved progress
	var saved_realm = SaveManager.get_narrative_flag("current_realm", "")
	var saved_index = int(SaveManager.get_narrative_flag("current_level_index", "-1"))
	if saved_index >= 0 and saved_realm != "":
		_current_level_index = saved_index
		_current_realm = saved_realm

func get_current_level() -> Dictionary:
	if _current_level_index < 0 or _current_level_index >= _level_sequence.size():
		return _level_sequence[0]
	return _level_sequence[_current_level_index]

func get_next_level() -> Dictionary:
	var next_idx = _current_level_index + 1
	if next_idx >= _level_sequence.size():
		return null
	return _level_sequence[next_idx]

func advance_to_next_level() -> bool:
	var next = get_next_level()
	if next == null:
		return _end_game()
	return _load_level(next)

func _load_level(level: Dictionary) -> bool:
	var scene = ResourceLoader.load(level["scene"])
	if scene == null:
		push_warning("GameFlowManager: level scene not found: %s" % level["scene"])
		return false

	var previous_realm = _current_realm
	_current_level_index = _level_sequence.find(func(l): return l["id"] == level["id"])
	_current_realm = level["realm"]

	# Save progress
	SaveManager.set_narrative_flag("current_realm", _current_realm)
	SaveManager.set_narrative_flag("current_level_index", _current_level_index)

	if previous_realm != _current_realm:
		realm_changed.emit(previous_realm, _current_realm)

	GameManager.load_scene(scene)
	return true

func complete_realm(realm: String) -> void:
	if not _realms_completed.has(realm):
		_realms_completed.append(realm)
		SaveManager.set_narrative_flag("realm_%s_complete" % realm, true)
		realm_completed.emit(realm)

func is_realm_completed(realm: String) -> bool:
	return _realms_completed.has(realm) or SaveManager.get_narrative_flag("realm_%s_complete" % realm, false)

func _end_game() -> bool:
	# Evaluate ending eligibility
	var ending_data = NarrativeFlags.ending_b_eligible()
	var ending: String
	if ending_data["eligible"]:
		ending = "embrace"
	else:
		ending = "fall"

	SaveManager.set_narrative_flag("ending_state", {"ending": ending})
	SaveManager.save_game()
	game_ended.emit(ending)
	return true

## Call when the player reaches the end of the final level.
func end_game() -> void:
	_end_game()

