extends Node
class_name GameManager

## GameManager - bootstrap scene / level manager.
##
## Owns scene transitions, the player reference, and the active level context.
## Keeps a single source of truth for "what scene is loaded" and exposes
## load_scene() / reload_scene() for other systems to request transitions.
##
## Configure autoloads in Project Settings -> Autoload before running:
##   EventBus        -> res://scripts/autoloads/EventBus.gd
##   GameManager     -> res://scripts/autoloads/GameManager.gd
##   SaveManager     -> res://scripts/autoloads/SaveManager.gd
##   SettingsManager -> res://scripts/autoloads/SettingsManager.gd

@export var player_scene: PackedScene
@export var start_scene: PackedScene

var current_player: Node = null
var current_scene_path: String = ""
var is_transitioning: bool = false

var _event_bus: EventBus
var _save_manager: SaveManager

func _ready() -> void:
	# Wire up core system signals
	_event_bus = get_node("/root/EventBus")
	_save_manager = get_node("/root/SaveManager")
	_event_bus.save_requested.connect(_on_save_requested)
	_event_bus.load_requested.connect(_on_load_requested)
	if start_scene:
		load_scene(start_scene)

func _on_save_requested() -> void:
	_save_manager.save_game()

func _on_load_requested(slot: String = "") -> void:
	_save_manager.load_game(slot)

func load_scene(scene: PackedScene, player_start_transform: Transform3D = Transform3D.IDENTITY) -> void:
	if is_transitioning:
		push_warning("GameManager: scene transition already in progress")
		return
	is_transitioning = true

	var tree = get_tree()
	if current_scene_path != "":
		var current = tree.get_current_scene()
		if current:
			current.queue_free()

	var instance = scene.instantiate()
	tree.root.add_child(instance)
	tree.current_scene = instance
	current_scene_path = scene.resource_path

	if player_scene:
		current_player = player_scene.instantiate()
		instance.add_child(current_player)
		if player_start_transform != Transform3D.IDENTITY:
			current_player.global_transform = player_start_transform
		else:
			var spawn = instance.find_child("SpawnPoint")
			if spawn:
				current_player.global_transform = spawn.global_transform

	is_transitioning = false
	_event_bus.scene_loaded.emit(current_scene_path)

func reload_scene() -> void:
	var scene = ResourceLoader.load(current_scene_path)
	if scene:
		load_scene(scene)

func get_player() -> Node:
	return current_player
