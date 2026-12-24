extends Node
class_name GameFlowManager

## GameFlowManager - orchestrates game progression through all realms.
##
## Level sequence (Level Design §4):
##   PRO-01 → INF-01..INF-07 → PUR-01..PUR-03 → PAR-01..PAR-03 → END-FALL / END-EMBRACE

signal realm_changed(previous: String, current: String)
signal realm_completed(realm: String)
signal game_ended(ending: String)  # "fall" or "embrace"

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
	{"id": "END-FALL", "realm": "ending", "scene": "res://scenes/levels/END-FALL.tscn"},
	{"id": "END-EMBRACE", "realm": "ending", "scene": "res://scenes/levels/END-EMBRACE.tscn"},
]

var current_level_index: int = -1
var current_realm: String = ""
var _realms_completed: Array = []

var _save_manager: SaveManager
var _game_manager: GameManager
var _narrative_flags: NarrativeFlags

func _ready() -> void:
	# Resume from save if available
	_save_manager = get_node("/root/SaveManager")
	_game_manager = get_node("/root/GameManager")
	_narrative_flags = get_node("/root/NarrativeFlags")

	var saved_index = int(_save_manager.get_narrative_flag("current_level_index", "-1"))
	if saved_index >= 0:
		current_level_index = saved_index
		current_realm = _save_manager.get_narrative_flag("current_realm", "")

func get_current_level() -> Dictionary:
	if current_level_index < 0 or current_level_index >= _level_sequence.size():
		return _level_sequence[0]
	return _level_sequence[current_level_index]

func get_level_by_id(level_id: String) -> Dictionary:
	for l in _level_sequence:
		if l.id == level_id:
			return l
	return _level_sequence[0]  # fallback to first level

func get_next_level() -> Dictionary:
	var next_idx = current_level_index + 1
	if next_idx >= _level_sequence.size():
		return _level_sequence[_level_sequence.size() - 1]  # fallback to last
	return _level_sequence[next_idx]

func advance_to_next_level() -> bool:
	var next = get_next_level()
	if next == null:
		return _end_game()
	return _load_level(next)

func load_level_by_id(level_id: String) -> bool:
	for i in range(_level_sequence.size()):
		if _level_sequence[i].id == level_id:
			current_level_index = i
			current_realm = _level_sequence[i].realm
			_save_progress()
			var scene = ResourceLoader.load(_level_sequence[i].scene)
			if scene:
				_game_manager.load_scene(scene)
				return true
			return false
	return false

func _load_level(level: Dictionary) -> bool:
	var previous_realm = current_realm
	current_level_index = _level_sequence.find(func(l): return l.id == level.id)
	current_realm = level.realm

	_save_progress()

	if previous_realm != current_realm:
		realm_changed.emit(previous_realm, current_realm)

	var scene = ResourceLoader.load(level.scene)
	if scene:
		_game_manager.load_scene(scene)
		return true
	return false

func complete_realm(realm: String) -> void:
	if not _realms_completed.has(realm):
		_realms_completed.append(realm)
		_save_manager.set_narrative_flag("realm_%s_complete" % realm, true)
		realm_completed.emit(realm)

func is_realm_completed(realm: String) -> bool:
	return _realms_completed.has(realm) or _save_manager.get_narrative_flag("realm_%s_complete" % realm, false)

func _save_progress() -> void:
	_save_manager.set_narrative_flag("current_realm", current_realm)
	_save_manager.set_narrative_flag("current_level_index", current_level_index)
	_save_manager.save_game()

func _end_game() -> bool:
	var ending_data = _narrative_flags.ending_b_eligible()
	var ending: String
	if ending_data.eligible:
		ending = "embrace"
	else:
		ending = "fall"

	var target_id = "END-%s" % ending.to_upper()
	_save_manager.set_narrative_flag("ending_state", {"ending": ending})
	_save_manager.save_game()

	# Load the ending scene directly
	for i in range(_level_sequence.size()):
		if _level_sequence[i].id == target_id:
			current_level_index = i
			current_realm = "ending"
			var scene = ResourceLoader.load(_level_sequence[i].scene)
			if scene:
				_game_manager.load_scene(scene)
				game_ended.emit(ending)
				return true
	return false

func end_game() -> void:
	_end_game()
