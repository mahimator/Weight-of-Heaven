extends Resource
class_name DialogueScene

## DialogueScene - one screenplay scene unit (61 of these exist).
##
##   - scene_id: stable ID (e.g. "PRO-01-S01")
##   - location: canonical Avartan place name
##   - nodes: ordered dialogue nodes
##   - start_node_id: first node to show

@export var scene_id: String = ""
@export var location: String = ""
@export var nodes: Array = []
@export var start_node_id: String = ""

## Look up a node by ID.
func get_node(node_id: String) -> DialogueNode:
	for n in nodes:
		if n is DialogueNode and n.id == node_id:
			return n
	return null

## Get the ordered list of node IDs.
func get_node_ids() -> Array:
	var ids: Array = []
	for n in nodes:
		if n is DialogueNode:
			ids.append(n.id)
	return ids

static func from_dict(d: Dictionary) -> DialogueScene:
	var scene = DialogueScene.new()
	scene.scene_id = d.get("scene_id", "")
	scene.location = d.get("location", "")
	scene.start_node_id = d.get("start_node_id", "")

	var node_list: Array = []
	for nd in d.get("nodes", []):
		node_list.append(DialogueNode.from_dict(nd))
	scene.nodes = node_list

	return scene

