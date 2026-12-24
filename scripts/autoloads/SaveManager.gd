extends Node

## SaveManager - versioned save / load with safe writes and migration.
##
## Save schema:
##   {
##     "schema_version": 1,
##     "player": { "position": [x,y,z], "scene": "res://..." },
##     "world_state": { "<entity_id>": <state> },
##     "puzzles": { "<puzzle_id>": <state> },
##     "narrative_flags": { "<flag_id>": <value> },
##     "discoveries": { "<discovery_id>": { "discovered": bool } },
##     "objects": { "<object_id>": { "position": [...], "state": ..., "owner": ... } },
##     "guides": { "lower": { "name": ..., "portrait_path": ... }, "upper": {...} },
##     "ending_state": { ... }
##   }
##
## Safe write: write to a temp file, then rename atomically.
## Migration: if schema_version differs, run migrators before applying.

const SAVE_SCHEMA_VERSION: int = 1
const SAVE_DIR: String = "user://saves"
const DEFAULT_SLOT: String = "autosave"

var current_slot: String = DEFAULT_SLOT
var save_data: Dictionary = {}

func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(SAVE_DIR))

func _get_slot_path(slot: String) -> String:
	return SAVE_DIR.path_join(slot + ".json")

func _get_temp_path(slot: String) -> String:
	return SAVE_DIR.path_join(slot + ".tmp")

## ---- Public API ----

func save_game(slot: String = "") -> bool:
	var target = slot if slot != "" else current_slot
	var path = _get_slot_path(target)
	var temp = _get_temp_path(target)

	var payload = _capture_state()

	var file = FileAccess.open(temp, FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: cannot open temp save file %s" % temp)
		return false
	file.store_string(JSON.stringify(payload, "\t"))
	file.close()

	var da = DirAccess.open(SAVE_DIR)
	if da == null:
		push_error("SaveManager: cannot open save dir %s" % SAVE_DIR)
		return false
	var err = da.rename(temp.get_file(), path.get_file())
	if err != OK:
		push_error("SaveManager: failed to finalize save %s (error %d)" % [path, err])
		return false

	current_slot = target
	save_data = payload.duplicate()
	EventBus.save_completed.emit(target)
	return true

func load_game(slot: String = "") -> bool:
	var target = slot if slot != "" else current_slot
	var path = _get_slot_path(target)

	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_warning("SaveManager: no save file at %s" % path)
		return false

	var json_text = file.get_as_text()
	file.close()

	var result = JSON.parse_string(json_text)
	if typeof(result) != TYPE_DICTIONARY:
		push_error("SaveManager: invalid save file root")
		return false

	var migrated = _migrate(result)
	save_data = migrated
	current_slot = target

	var player_data := _get_dict(migrated, "player")
	var saved_scene := String(player_data.get("scene", ""))
	if not saved_scene.is_empty() and saved_scene != GameManager.current_scene_path:
		if ResourceLoader.exists(saved_scene):
			var packed_scene := ResourceLoader.load(saved_scene) as PackedScene
			if packed_scene:
				GameManager.load_scene(packed_scene)
				call_deferred("_apply_loaded_state", migrated)
				return true

	_apply_state(migrated)
	EventBus.load_completed.emit()
	return true

func has_save(slot: String = "") -> bool:
	var target = slot if slot != "" else current_slot
	return FileAccess.file_exists(_get_slot_path(target))

func clear_save(slot: String = "") -> bool:
	var target = slot if slot != "" else current_slot
	var path = _get_slot_path(target)
	if FileAccess.file_exists(path):
		var da = DirAccess.open(SAVE_DIR)
		if da:
			da.remove(path.get_file())
		save_data = {}
		return true
	return false

## ---- State capture / apply ----

func _capture_state() -> Dictionary:
	var player = GameManager.get_player()
	var player_pos = Vector3.ZERO
	var player_scene = ""
	if player:
		player_pos = player.global_position
		player_scene = GameManager.current_scene_path

	return {
		"schema_version": SAVE_SCHEMA_VERSION,
		"player": {
			"position": [player_pos.x, player_pos.y, player_pos.z],
			"scene": player_scene
		},
		"world_state": _get_dict(save_data, "world_state"),
		"puzzles": _get_dict(save_data, "puzzles"),
		"narrative_flags": _get_dict(save_data, "narrative_flags"),
		"discoveries": _get_dict(save_data, "discoveries"),
		"objects": _get_dict(save_data, "objects"),
		"guides": _get_dict(save_data, "guides"),
		"ending_state": _get_dict(save_data, "ending_state")
	}

func _apply_loaded_state(data: Dictionary) -> void:
	_apply_state(data)
	EventBus.load_completed.emit()

func _apply_state(data: Dictionary) -> void:
	if get_node_or_null("/root/PuzzleManager"):
		PuzzleManager.restore_from_save(_get_dict(data, "puzzles"))

	var player = GameManager.get_player()
	if player:
		var pos_data = _get_dict(data, "player").get("position", [])
		if pos_data.size() >= 3:
			player.global_position = Vector3(pos_data[0], pos_data[1], pos_data[2])

	for key in ["world_state", "puzzles", "narrative_flags", "discoveries", "objects", "guides", "ending_state"]:
		var sub = _get_dict(data, key)
		for entry_key in sub:
			EventBus.state_changed.emit(String(entry_key), sub[entry_key])

## ---- Migration ----

func _migrate(data: Dictionary) -> Dictionary:
	var version = data.get("schema_version", 0)
	if version == SAVE_SCHEMA_VERSION:
		return data

	push_warning("SaveManager: save schema version %d migrated to %d" % [version, SAVE_SCHEMA_VERSION])
	data["schema_version"] = SAVE_SCHEMA_VERSION
	return data

## ---- Helpers ----

func _get_dict(d: Dictionary, key: String) -> Dictionary:
	var v = d.get(key, {})
	if typeof(v) != TYPE_DICTIONARY:
		return {}
	return v

## ---- Convenience setters for systems ----

func set_world_state(entity_id: String, value: Variant) -> void:
	var ws = _get_dict(save_data, "world_state")
	ws[entity_id] = value
	save_data["world_state"] = ws
	EventBus.state_changed.emit(entity_id, value)

func get_world_state(entity_id: String, default: Variant = null) -> Variant:
	return _get_dict(save_data, "world_state").get(entity_id, default)

func set_puzzle_state(puzzle_id: String, state: Variant) -> void:
	var ps = _get_dict(save_data, "puzzles")
	ps[puzzle_id] = state
	save_data["puzzles"] = ps
	EventBus.state_changed.emit(puzzle_id, state)

func get_puzzle_state(puzzle_id: String, default: Variant = null) -> Variant:
	return _get_dict(save_data, "puzzles").get(puzzle_id, default)

func set_narrative_flag(flag_id: String, value: Variant) -> void:
	var nf = _get_dict(save_data, "narrative_flags")
	nf[flag_id] = value
	save_data["narrative_flags"] = nf
	EventBus.narrative_flag_set.emit(flag_id, value)

func get_narrative_flag(flag_id: String, default: Variant = false) -> Variant:
	return _get_dict(save_data, "narrative_flags").get(flag_id, default)

func set_object_state(object_id: String, state: Dictionary) -> void:
	var objs = _get_dict(save_data, "objects")
	objs[object_id] = state
	save_data["objects"] = objs

func get_object_state(object_id: String, default: Dictionary = {}) -> Dictionary:
	return _get_dict(save_data, "objects").get(object_id, default)

func set_guide_data(guide_id: String, name: String, portrait_path: String = "") -> void:
	var guides = _get_dict(save_data, "guides")
	guides[guide_id] = {
		"name": name,
		"portrait_path": portrait_path
	}
	save_data["guides"] = guides

func get_guide_data(guide_id: String) -> Dictionary:
	return _get_dict(save_data, "guides").get(guide_id, {})
