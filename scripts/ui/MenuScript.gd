extends Node
class_name MenuScript

## MenuScript - main menu logic.
##
## Handles New Game, Load Game, Settings, and Quit.

@onready var _btn_new_game: Button = get_node("BtnNewGame")
@onready var _btn_load_game: Button = get_node("BtnLoadGame")
@onready var _btn_settings: Button = get_node("BtnSettings")
@onready var _btn_quit: Button = get_node("BtnQuit")
@onready var _save_manager: SaveManager = get_node("/root/SaveManager")
@onready var _game_flow_manager: GameFlowManager = get_node("/root/GameFlowManager")
@onready var _game_manager: GameManager = get_node("/root/GameManager")

func _ready() -> void:
	_btn_new_game.pressed.connect(_on_new_game)
	_btn_load_game.pressed.connect(_on_load_game)
	_btn_settings.pressed.connect(_on_settings)
	_btn_quit.pressed.connect(_on_quit)

	# Disable load if no save exists
	if not _save_manager.has_save():
		_btn_load_game.disabled = true

func _on_new_game() -> void:
	# Start fresh - clear any existing save and start at PRO-01
	_save_manager.clear_save()
	_game_flow_manager.load_level_by_id("PRO-01")

func _on_load_game() -> void:
	if _save_manager.has_save():
		_save_manager.load_game()
		# Resume at saved level
		var realm = _save_manager.get_narrative_flag("current_realm", "")
		var index = int(_save_manager.get_narrative_flag("current_level_index", "-1"))
		if index >= 0:
			_game_flow_manager.current_level_index = index
			_game_flow_manager.current_realm = realm
			var level = _game_flow_manager.get_current_level()
			var scene = ResourceLoader.load(level.scene)
			if scene:
				_game_manager.load_scene(scene)

func _on_settings() -> void:
	# Settings would open a settings panel
	push_warning("Settings panel not yet implemented")

func _on_quit() -> void:
	get_tree().quit()
