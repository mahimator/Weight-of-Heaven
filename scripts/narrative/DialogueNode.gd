extends Resource
class_name DialogueNode

## DialogueNode - a single beat in a screenplay scene.
##
## Fields match the Screenplay contract:
##   - id: stable node ID
##   - speaker: character ID (dev, gayatri, virgil, beatrice, etc.)
##   - text: spoken line
##   - original_script: original-language text (poetry, etc.)
##   - romanised: plain Romanised reading (performance support only)
##   - gloss: English gloss
##   - is_poetry: true for original verse
##   - choices: array of DialogueChoice
##   - condition: narrative flag required to show this node
##   - effects: flags set when this node is shown
##   - audio_cue: audio event name
##   - duration: suggested display time (seconds)

@export var id: String = ""
@export var speaker: String = ""
@export var text: String = ""
@export var original_script: String = ""
@export var romanised: String = ""
@export var gloss: String = ""
@export var is_poetry: bool = false
@export var choices: Array = []
@export var condition: String = ""
@export var effects: Dictionary = {}
@export var audio_cue: String = ""
@export var duration: float = 4.0

## Create a dialogue node from a dictionary (e.g. loaded from JSON/Ink).
static func from_dict(d: Dictionary) -> DialogueNode:
	var node = DialogueNode.new()
	node.id = d.get("id", "")
	node.speaker = d.get("speaker", "")
	node.text = d.get("text", "")
	node.original_script = d.get("original_script", "")
	node.romanised = d.get("romanised", "")
	node.gloss = d.get("gloss", "")
	node.is_poetry = d.get("is_poetry", false)
	node.condition = d.get("condition", "")
	node.effects = d.get("effects", {})
	node.audio_cue = d.get("audio_cue", "")
	node.duration = d.get("duration", 4.0)

	var choice_list: Array = []
	for c in d.get("choices", []):
		choice_list.append(DialogueChoice.from_dict(c))
	node.choices = choice_list

	return node

