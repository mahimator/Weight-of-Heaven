extends CanvasLayer
class_name InteractionPromptUI

## InteractionPromptUI - minimal contextual interaction prompt (SRS Section 7.1).
##
## Shows the display name of the currently available interactable. Device
## agnostic; reads the current action name from InputMap.

@export_group("Style")
@export var font_size: int = 18
@export var font_color: Color = Color(1, 1, 1, 1)
@export var background_color: Color = Color(0, 0, 0, 0.6)
@export var show_action_hint: bool = true

var _label: Label = null
var _visible: bool = false

var _event_bus: EventBus

func _ready() -> void:
	_label = Label.new()
	_label.anchor_left = 0.0
	_label.anchor_right = 1.0
	_label.anchor_top = 1.0
	_label.anchor_bottom = 1.0
	_label.offset_left = 0
	_label.offset_right = 0
	_label.offset_top = -120
	_label.offset_bottom = -120
	_label.add_theme_font_size_override("font_size", font_size)
	_label.add_theme_color_override("font_color", font_color)
	var bg = StyleBoxFlat.new()
	bg.bg_color = background_color
	bg.border_width_top = 8
	bg.border_width_bottom = 8
	bg.border_width_left = 16
	bg.border_width_right = 16
	_label.add_theme_stylebox_override("normal", bg)
	add_child(_label)
	_label.visible = false

	_event_bus = get_node("/root/EventBus")
	_event_bus.interaction_available.connect(_on_available)
	_event_bus.interaction_unavailable.connect(_on_unavailable)

func _on_available(interactable: Interactable) -> void:
	var text = interactable.get_display_name()
	if show_action_hint:
		text += " [E]"
	_label.text = text
	_label.visible = true
	_visible = true

func _on_unavailable(_interactable: Interactable) -> void:
	_label.visible = false
	_visible = false
