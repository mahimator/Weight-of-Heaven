extends Node
class_name DialogueManager

## DialogueManager - plays back screenplay dialogue scenes.
##
## Loads DialogueScene resources by scene ID, evaluates conditions against
## NarrativeFlags, applies effects, and emits signals for the UI to render.
##
## Dialogue data is authored from 06-SCREENPLAY.md (the single source of
## truth for all spoken lines). This manager never contains dialogue itself.

signal dialogue_started(scene_id: String)
signal dialogue_ended(scene_id: String)
signal node_changed(node: DialogueNode)
signal choices_available(choices: Array)
signal choice_selected(choice: DialogueChoice)
signal audio_play(event_name: String)

# --- Internal ---
var _current_scene: DialogueScene = null
var _current_node: DialogueNode = null
var _node_index: int = -1
var _is_active: bool = false

var _narrative_flags: NarrativeFlags

func _ready() -> void:
	_narrative_flags = get_node("/root/NarrativeFlags")

## Start a dialogue scene by scene ID. Returns false if not found or
## the scene's condition is not met.
func start_scene(scene_id: String) -> bool:
	var scene = _load_scene(scene_id)
	if scene == null:
		push_warning("DialogueManager: scene %s not found" % scene_id)
		return false

	_current_scene = scene
	_node_index = -1
	_is_active = true

	dialogue_started.emit(scene_id)
	return _advance()

## Advance to the next node, or show choices if the current node has them.
func advance() -> bool:
	if not _is_active or _current_scene == null:
		return false
	return _advance()

## Select a choice by index in the current choices array.
func select_choice(choice_index: int) -> bool:
	if not _is_active or _current_node == null:
		return false
	var choices = _current_node.choices
	if choice_index < 0 or choice_index >= choices.size():
		return false

	var choice = choices[choice_index]

	# Check choice condition
	if choice.condition != "" and not _narrative_flags.is_set(choice.condition):
		return false

	# Apply choice effects
	_apply_effects(choice.effects)
	choice_selected.emit(choice)

	# Jump to target node
	if choice.target_node_id != "":
		var target_idx = _find_node_index(choice.target_node_id)
		if target_idx >= 0:
			_node_index = target_idx - 1  # _advance increments
			return _advance()
		return false

	# No target: end dialogue
	_end_dialogue()
	return false

## End the current dialogue scene.
func end_dialogue() -> void:
	_end_dialogue()

## Is a dialogue scene currently active?
func is_active() -> bool:
	return _is_active

## Get the currently displayed node.
func get_current_node() -> DialogueNode:
	return _current_node

## --- Internals ---

func _load_scene(scene_id: String) -> DialogueScene:
	# Dialogue scenes are authored as DialogueScene resources.
	# Path convention: res://data/dialogue/<SCENE_ID>.tres
	var path = "res://data/dialogue/%s.tres" % scene_id
	var res = ResourceLoader.load(path)
	if res is DialogueScene:
		return res
	return null

func _advance() -> bool:
	_node_index += 1

	# Skip nodes whose conditions aren't met
	while _node_index < _current_scene.nodes.size():
		var node = _current_scene.nodes[_node_index]
		if node is DialogueNode:
			if node.condition != "" and not _narrative_flags.is_set(node.condition):
				_node_index += 1
				continue
			# Apply node effects
			_apply_effects(node.effects)
			_current_node = node
			node_changed.emit(node)
			if node.audio_cue != "":
				audio_play.emit(node.audio_cue)
			return true
		_node_index += 1

	# No more nodes: check for choices on the last shown node
	if _current_node != null and _current_node.choices.size() > 0:
		var valid_choices: Array = []
		for c in _current_node.choices:
			if c.condition == "" or _narrative_flags.is_set(c.condition):
				valid_choices.append(c)
		if valid_choices.size() > 0:
			choices_available.emit(valid_choices)
			return true

	_end_dialogue()
	return false

func _find_node_index(node_id: String) -> int:
	for i in range(_current_scene.nodes.size()):
		var n = _current_scene.nodes[i]
		if n is DialogueNode and n.id == node_id:
			return i
	return -1

func _apply_effects(effects: Dictionary) -> void:
	if typeof(effects) != TYPE_DICTIONARY:
		return
	for key in effects:
		_narrative_flags.set_flag(key, effects[key])

func _end_dialogue() -> void:
	if _current_scene != null:
		dialogue_ended.emit(_current_scene.scene_id)
	_current_scene = null
	_current_node = null
	_node_index = -1
	_is_active = false
