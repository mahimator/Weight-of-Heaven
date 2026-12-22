extends Resource
class_name DialogueChoice

## DialogueChoice - a player-selectable branch option.
##
##   - label: text shown to the player
##   - target_node_id: the dialogue node to jump to
##   - condition: narrative flag required to show this choice
##   - effects: flags set when this choice is selected

@export var label: String = ""
@export var target_node_id: String = ""
@export var condition: String = ""
@export var effects: Dictionary = {}

static func from_dict(d: Dictionary) -> DialogueChoice:
	var c = DialogueChoice.new()
	c.label = d.get("label", "")
	c.target_node_id = d.get("target_node_id", "")
	c.condition = d.get("condition", "")
	c.effects = d.get("effects", {})
	return c

