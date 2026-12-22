extends Node
class_name MenuScript

## MenuScript - main menu logic.
##
## Handles New Game, Load Game, Settings, and Quit.

@onready var _btn_new_game: Button = get_node("BtnNewGame")
@onready var _btn_load_game: Button = get_node("BtnLoadGame")
@onready var _btn_settings: Button = get_node("BtnSettings")
@onready var _btn_quit: Button = get_node("BtnQuit")

func _ready() -> void:
	_btn_new_game.pressed.connect(_on_new_game)
	_btn_load_game.pressed.connect(_on_load_game)
	_btn_settings.pressed.connect(_on_settings)
	_btn_quit.pressed.connect(_on_quit)

	# Disable load if no save exists
	if not SaveManager.has_save():
		_btn_load_game.disabled = true

func _on_new_game() -> void:
	# Start fresh - clear any existing save and start at PRO-01
	SaveManager.clear_save()
	GameFlowManager.load_level_by_id("PRO-01")

func _on_load_game() -> void:
	if SaveManager.has_save():
		SaveManager.load_game()
		# Resume at saved level
		var realm = SaveManager.get_narrative_flag("current_realm", "")
		var index = int(SaveManager.get_narrative_flag("current_level_index", "-1"))
		if index >= 0:
			GameFlowManager.current_level_index = index
			GameFlowManager.current_realm = realm
			var level = GameFlowManager.get_current_level()
			var scene = ResourceLoader.load(level.scene)
			if scene:
				GameManager.load_scene(scene)

func _on_settings() -> void:
	# Settings would open a settings panel
	push_warning("Settings panel not yet implemented")

func _on_quit() -> void:
	get_tree().quit()

