extends Node3D
class_name CharacterVisual

## Shows the imported character mesh when present. The primitive fallback keeps
## the controller testable while source GLBs are re-exported with their meshes.

@export var model_root_path: NodePath = NodePath("ModelRoot")
@export var fallback_root_path: NodePath = NodePath("Fallback")

func _ready() -> void:
	var model_root := get_node_or_null(model_root_path)
	var fallback := get_node_or_null(fallback_root_path) as Node3D
	var has_mesh := false

	if model_root:
		var mesh_nodes := model_root.find_children("*", "MeshInstance3D", true, false)
		for mesh_node in mesh_nodes:
			var mesh_instance := mesh_node as MeshInstance3D
			if mesh_instance and mesh_instance.mesh:
				has_mesh = true
				break

	if fallback:
		fallback.visible = not has_mesh

	if not has_mesh:
		push_warning("CharacterVisual: imported model has no mesh; showing temporary PSX proxy.")
