extends Node
class_name JournalManager

## JournalManager - records discoveries and clues (SRS §11).
##
## Each discovery has: stable ID, display title, content/description,
## discovery source, optional associated characters/locations/topics,
## optional dialogue unlock references, optional completion state.
##
## Discoveries are persisted via SaveManager under "discoveries".

signal discovery_added(discovery_id: String)
signal discovery_updated(discovery_id: String)

var _discoveries: Dictionary = {}

var _save_manager: SaveManager

func _ready() -> void:
	_save_manager = get_node("/root/SaveManager")
	var saved = _save_manager.save_data.get("discoveries", {})
	if typeof(saved) == TYPE_DICTIONARY:
		_discoveries = saved.duplicate()

## Record a discovery. Returns true if newly discovered.
func add_discovery(discovery_id: String, data: Dictionary) -> bool:
	var existing = _discoveries.get(discovery_id)
	if existing != null:
		# Update but don't re-announce as new
		var merged = existing.duplicate()
		merged.merge(data)
		_discoveries[discovery_id] = merged
		_save()
		discovery_updated.emit(discovery_id)
		return false

	_discoveries[discovery_id] = {
		"discovered": true,
		"discovery_time": Time.get_datetime_string_from_system()
	}.duplicate()
	_discoveries[discovery_id].merge(data)
	_save()
	discovery_added.emit(discovery_id)
	return true

## Get discovery data.
func get_discovery(discovery_id: String) -> Dictionary:
	return _discoveries.get(discovery_id, {})

## Check if a discovery has been made.
func is_discovered(discovery_id: String) -> bool:
	return _discoveries.has(discovery_id)

## Get all discoveries.
func get_all_discoveries() -> Dictionary:
	return _discoveries.duplicate()

## Mark a discovery as reviewed/complete.
func mark_reviewed(discovery_id: String) -> void:
	if _discoveries.has(discovery_id):
		_discoveries[discovery_id]["reviewed"] = true
		_save()
		discovery_updated.emit(discovery_id)

func _save() -> void:
	_save_manager.save_data["discoveries"] = _discoveries.duplicate()
	_save_manager.save_game()
