extends CanvasLayer
class_name DialogueUI

## Lightweight, pausable dialogue panel for the first playable narrative pass.
## Dialogue source stays in screenplay documents; scenes provide a small excerpt
## for prototype testing. No voice playback is required.

var _panel: PanelContainer
var _speaker: Label
var _body: Label
var _continue_hint: Label
var _lines: Array[Dictionary] = []
var _line_index: int = 0
var _scene_id: String = ""
var _active: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_to_group("dialogue_ui")
	_build_ui()

func _build_ui() -> void:
	_panel = PanelContainer.new()
	_panel.anchor_left = 0.08
	_panel.anchor_right = 0.92
	_panel.anchor_top = 1.0
	_panel.anchor_bottom = 1.0
	_panel.offset_top = -210
	_panel.offset_bottom = -28
	_panel.visible = false

	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.035, 0.028, 0.035, 0.96)
	panel_style.border_color = Color(0.55, 0.42, 0.3, 0.9)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(2)
	panel_style.content_margin_left = 24
	panel_style.content_margin_right = 24
	panel_style.content_margin_top = 16
	panel_style.content_margin_bottom = 14
	_panel.add_theme_stylebox_override("panel", panel_style)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation", 8)
	_panel.add_child(stack)

	_speaker = Label.new()
	_speaker.add_theme_font_size_override("font_size", 16)
	_speaker.add_theme_color_override("font_color", Color(0.83, 0.69, 0.5, 1))
	stack.add_child(_speaker)

	_body = Label.new()
	_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_body.add_theme_font_size_override("font_size", 21)
	_body.add_theme_color_override("font_color", Color(0.95, 0.92, 0.86, 1))
	_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stack.add_child(_body)

	_continue_hint = Label.new()
	_continue_hint.text = "E / Enter  ·  Continue"
	_continue_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_continue_hint.add_theme_font_size_override("font_size", 13)
	_continue_hint.add_theme_color_override("font_color", Color(0.65, 0.61, 0.58, 1))
	stack.add_child(_continue_hint)

	add_child(_panel)

func start_dialogue(scene_id: String, dialogue_script: String) -> bool:
	if _active:
		return false

	_lines.clear()
	for raw_line in dialogue_script.split("\n", false):
		var separator := raw_line.find("|")
		if separator <= 0:
			continue
		_lines.append({
			"speaker": raw_line.substr(0, separator).strip_edges(),
			"text": raw_line.substr(separator + 1).strip_edges()
		})

	if _lines.is_empty():
		push_warning("DialogueUI: scene '%s' contains no valid dialogue lines." % scene_id)
		return false

	_scene_id = scene_id
	_line_index = 0
	_active = true
	_panel.visible = true
	get_tree().paused = true
	EventBus.dialogue_scene_started.emit(scene_id)
	_show_current_line()
	return true

func _input(event: InputEvent) -> void:
	if not _active:
		return
	if event.is_action_pressed("ui_cancel"):
		_end_dialogue()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_accept") or event.is_action_pressed("interact"):
		_advance()
		get_viewport().set_input_as_handled()

func _advance() -> void:
	_line_index += 1
	if _line_index >= _lines.size():
		_end_dialogue()
		return
	_show_current_line()

func _show_current_line() -> void:
	var entry: Dictionary = _lines[_line_index]
	_speaker.text = String(entry.get("speaker", ""))
	_body.text = String(entry.get("text", ""))

func _end_dialogue() -> void:
	_active = false
	_panel.visible = false
	get_tree().paused = false
	EventBus.dialogue_scene_ended.emit(_scene_id)
	_scene_id = ""
	_lines.clear()
