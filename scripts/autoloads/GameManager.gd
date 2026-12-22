extends Node

## Owns the active player and scene context. The current main scene may place
## its player directly; register_player supports that as well as spawned scenes.

@export var player_scene: PackedScene
@export var start_scene: PackedScene

var current_player: Node3D = null
var current_scene_path: String = ""
var is_transitioning: bool = false

func _ready() -> void:
	EventBus.save_requested.connect(_on_save_requested)
	EventBus.load_requested.connect(_on_load_requested)
	if start_scene:
		load_scene(start_scene)

func register_player(player: Node3D) -> void:
	current_player = player
	if is_instance_valid(player):
		var active_scene := get_tree().current_scene
		if active_scene and not active_scene.scene_file_path.is_empty():
			current_scene_path = active_scene.scene_file_path

func unregister_player(player: Node3D) -> void:
	if current_player == player:
		current_player = null

func _on_save_requested() -> void:
	SaveManager.save_game()

func _on_load_requested(slot: String = "") -> void:
	SaveManager.load_game(slot)

func load_scene(scene: PackedScene, player_start_transform: Transform3D = Transform3D.IDENTITY) -> void:
	if is_transitioning or not scene:
		return
	is_transitioning = true

	var tree := get_tree()
	var current := tree.current_scene
	if current:
		current.queue_free()

	var instance := scene.instantiate()
	tree.root.add_child(instance)
	tree.current_scene = instance
	current_scene_path = scene.resource_path
	current_player = null

	if player_scene:
		var player := player_scene.instantiate() as Node3D
		instance.add_child(player)
		if player_start_transform != Transform3D.IDENTITY:
			player.global_transform = player_start_transform
		else:
			var spawn := instance.find_child("SpawnPoint", true, false) as Node3D
			if spawn:
				player.global_transform = spawn.global_transform
		register_player(player)

	is_transitioning = false
	EventBus.scene_loaded.emit(current_scene_path)

func reload_scene() -> void:
	if current_scene_path.is_empty():
		return
	var packed := ResourceLoader.load(current_scene_path) as PackedScene
	if packed:
		load_scene(packed)

func get_player() -> Node3D:
	if is_instance_valid(current_player):
		return current_player
	var scene := get_tree().current_scene
	if scene:
		var found := scene.find_child("Player", true, false)
		if found is Node3D:
			current_player = found
			return current_player
	return null
