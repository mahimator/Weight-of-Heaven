extends Node

## Defines a predictable keyboard layout for prototype and desktop builds.
## Existing user bindings are preserved; defaults are only added when absent.

func _ready() -> void:
	_add_keys("move_forward", [KEY_W, KEY_UP])
	_add_keys("move_back", [KEY_S, KEY_DOWN])
	_add_keys("move_left", [KEY_A, KEY_LEFT])
	_add_keys("move_right", [KEY_D, KEY_RIGHT])
	_add_keys("sprint", [KEY_SHIFT], false)
	_add_keys("jump", [KEY_SPACE])
	_add_keys("crouch", [KEY_CTRL], false)
	_add_keys("interact", [KEY_E])
	_add_keys("drop_carried", [KEY_Q])
	_add_keys("rotate_left", [KEY_Z])
	_add_keys("rotate_right", [KEY_X])

func _add_keys(action_name: String, keycodes: Array, physical: bool = true) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name, 0.2)

	for keycode in keycodes:
		var event := InputEventKey.new()
		if physical:
			event.physical_keycode = keycode
		else:
			event.keycode = keycode
		if not InputMap.action_has_event(action_name, event):
			InputMap.action_add_event(action_name, event)
