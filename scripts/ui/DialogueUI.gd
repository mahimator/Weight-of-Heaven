extends CanvasLayer
class_name DialogueUI

## DialogueUI - renders dialogue nodes and choices (SRS §11, §12).
##
## Shows speaker name, subtitle text, optional original-language poetry
## with Romanised reading and English gloss, and choice buttons.
## Device agnostic - works with keyboard and controller.

@export_group("Style")
@export var font_size: int = 24
@export var font_color: Color = Color(1, 1, 1, 1)
@export var speaker_color: Color = Color(0.8, 0.8, 1.0, 1)
@export var background_color: Color = Color(0, 0, 0, 0.75)
@export var choice_font_size: int = 20
@export var choice_color: Color = Color(1, 1, 1, 1)

# --- Internal ---
var _panel: PanelContainer = null
var _vbox: VBoxContainer = null
var _speaker_label: Label = null
var _text_label: Label = null
var _poetry_label: Label = null
var _gloss_label: Label = null
var _choices_container: VBoxContainer = null
var _visible: bool = false

var _dialogue_manager: DialogueManager

func _ready() -> void:
	_build_ui()
	_visible = false
	_panel.visible = False

	_dialogue_manager = get_node("/root/DialogueManager")
	_dialogue_manager.node_changed.connect(_on_node_changed)
	_dialogue_manager.choices_available.connect(_on_choices_available)
	_dialogue_manager.dialogue_ended.connect(_on_dialogue_ended)

func _build_ui() -> void:
	# Main panel
	_panel = PanelContainer.new()
	_panel.anchor_left = 0.0
	_panel.anchor_right = 1.0
	_panel.anchor_top = 1.0
	_panel.anchor_bottom = 1.0
	_panel.offset_left = 80
	_panel.offset_right = -80
	_panel.offset_top = -180
	_panel.offset_bottom = -40
	var style = StyleBoxFlat.new()
	style.bg_color = background_color
	style.border_width_top = 4
	style.border_width_bottom = 4
	style.border_width_left = 4
	style.border_width_right = 4
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)

	_vbox = VBoxContainer.new()
	_vbox.custom_minimum_size = Vector2(700, 140)
	_panel.add_child(_vbox)

	# Speaker label
	_speaker_label = Label.new()
	_speaker_label.add_theme_font_size_override("font_size", font_size)
	_speaker_label.add_theme_color_override("font_color", speaker_color)
	_speaker_label.visible = false
	_vbox.add_child(_speaker_label)

	# Main text
	_text_label = Label.new()
	_text_label.add_theme_font_size_override("font_size", font_size)
	_text_label.add_theme_color_override("font_color", font_color)
	_vbox.add_child(_text_label)

	# Original script (poetry)
	_poetry_label = Label.new()
	_poetry_label.add_theme_font_size_override("font_size", font_size - 4)
	_poetry_label.add_theme_color_override("font_color", Color(0.9, 0.9, 0.7, 1))
	_poetry_label.visible = false
	_vbox.add_child(_poetry_label)

	# Gloss
	_gloss_label = Label.new()
	_gloss_label.add_theme_font_size_override("font_size", font_size - 6)
	_gloss_label.add_theme_color_override("font_color", Color(0.6, 0.6, 0.6, 1))
	_gloss_label.visible = false
	_vbox.add_child(_gloss_label)

	# Choices container
	_choices_container = VBoxContainer.new()
	_choices_container.visible = false
	_vbox.add_child(_choices_container)

func _on_node_changed(node: DialogueNode) -> void:
	# Clear previous choices
	if _choices_container:
		for child in _choices_container.get_children():
			child.queue_free()
		_choices_container.visible = false

	if node.is_poetry and node.original_script != "":
		_speaker_label.text = node.speaker
		_speaker_label.visible = true
		_text_label.text = ""
		_poetry_label.text = node.original_script
		_poetry_label.visible = true
		if node.romanised != "":
			var roman = Label.new()
			roman.add_theme_font_size_override("font_size", font_size - 6)
			roman.add_theme_color_override("font_color", Color(0.7, 0.7, 0.7, 1))
			roman.text = node.romanised
			roman.visible = true
			_vbox.add_child(roman)
		if node.gloss != "":
			var gloss = Label.new()
			gloss.add_theme_font_size_override("font_size", font_size - 6)
			gloss.add_theme_color_override("font_color", Color(0.6, 0.6, 0.6, 1))
			gloss.text = node.gloss
			gloss.visible = true
			_vbox.add_child(gloss)
	else:
		_speaker_label.text = node.speaker
		_speaker_label.visible = node.speaker != ""
		_text_label.text = node.text
		_poetry_label.visible = false

	_panel.visible = true
	_visible = true

func _on_choices_available(choices: Array) -> void:
	_choices_container.visible = true
	for c in choices:
		var btn = Button.new()
		btn.text = c.label
		btn.custom_minimum_size = Vector2(200, 40)
		# Capture the choice for the callback
		var choice_ref = c
		btn.pressed.connect(func(): _on_choice_selected(choice_ref))
		_choices_container.add_child(btn)

func _on_choice_selected(choice: DialogueChoice) -> void:
	_choices_container.visible = false
	var node = _dialogue_manager.get_current_node()
	if node:
		for i in range(node.choices.size()):
			if node.choices[i] == choice:
				_dialogue_manager.select_choice(i)
				break

func _on_dialogue_ended(_scene_id: String) -> void:
	_panel.visible = false
	_visible = false

func _process(_delta: float) -> void:
	# Allow skipping with space or enter (ui_accept)
	if _visible and Input.is_action_just_pressed("ui_accept"):
		if _choices_container.visible:
			return  # wait for choice
		_dialogue_manager.advance()
