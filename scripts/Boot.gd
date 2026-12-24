extends Node
class_name Boot

## Boot - application bootstrap scene.
##
## The project's run/main_scene. On ready, hands off to the main menu.
## GameManager (autoload) owns level transitions from there on.

func _ready() -> void:
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
