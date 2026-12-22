extends CanvasLayer
class_name InteractionPromptUI

## Minimal readable contextual prompt with a PSX-style dark panel.

@export_group("Style")
@export var font_size: int = 18
@export var font_color: Color = Color(0.96, 0.91, 0.82, 1)
@export var background_color: Color = Color(0.035, 0.03, 0.04, 0.88)
@export var show_action_hint: bool = true

var _panel: PanelContainer
var _label: Label

func _ready() -> void:
	_panel = PanelContainer.new()
	_panel.anchor_left = 0.5
	_panel.anchor_right = 0.5
	_panel.anchor_top = 1.0
	_panel.anchor_bottom = 1.0
	_panel.offset_left = -240
	_panel.offset_right = 240
	_panel.offset_top = -86
	_panel.offset_bottom = -38
	_panel.visible = false

	var style := StyleBoxFlat.new()
	style.bg_color = background_color
	style.border_color = Color(0.55, 0.42, 0.3, 0.8)
	style.set_border_width_all(1)
	style.set_corner_radius_all(2)
	style.content_margin_left = 14
	style.content_margin_right = 14
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	_panel.add_theme_stylebox_override("panel", style)

	_label = Label.new()
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.add_theme_font_size_override("font_size", font_size)
	_label.add_theme_color_override("font_color", font_color)
	_panel.add_child(_label)
	add_child(_panel)

	EventBus.interaction_available.connect(_on_available)
	EventBus.interaction_unavailable.connect(_on_unavailable)

func _on_available(interactable: Interactable) -> void:
	if not is_instance_valid(interactable):
		return
	var prompt_text := interactable.get_display_name()
	if show_action_hint:
		prompt_text += "   [E]"
	_label.text = prompt_text
	_panel.visible = true

func _on_unavailable(_interactable: Interactable) -> void:
	_panel.visible = false
