@tool
extends EditorScript
## Run from FileSystem > right-click this script > Run.
## Creates SpriteFrames resources with one named animation per atlas cell.
## This is an atlas-slicing convenience tool, not a claim that placeholder poses
## are finished animation sequences.

const SHEETS := [
	{"source":"res://assets/2d/sprites/characters/CH-001-004_principals.svg","output":"res://assets/2d/generated/CH-001-004_principals_frames.tres","cols":4,"rows":4,"cell":Vector2i(96,128)},
	{"source":"res://assets/2d/sprites/characters/CH-005-016_supporting-cast.svg","output":"res://assets/2d/generated/CH-005-016_supporting-cast_frames.tres","cols":4,"rows":4,"cell":Vector2i(96,128)},
	{"source":"res://assets/2d/sprites/props/PRP-001-016_shared-props.svg","output":"res://assets/2d/generated/PRP-001-016_shared-props_frames.tres","cols":4,"rows":4,"cell":Vector2i(128,128)},
	{"source":"res://assets/2d/sprites/effects/VFX-001-016_atmosphere.svg","output":"res://assets/2d/generated/VFX-001-016_atmosphere_frames.tres","cols":4,"rows":4,"cell":Vector2i(128,128)}
]

func _run() -> void:
	DirAccess.make_dir_recursive_absolute("res://assets/2d/generated")
	for spec in SHEETS:
		var atlas: Texture2D = load(spec.source)
		if atlas == null:
			push_error("Could not load SVG atlas: " + spec.source)
			continue
		var frames := SpriteFrames.new()
		frames.remove_animation("default")
		for row in range(spec.rows):
			for col in range(spec.cols):
				var index := row * spec.cols + col
				var animation_name := "cell_%02d" % index
				frames.add_animation(animation_name)
				frames.set_animation_loop(animation_name, false)
				frames.set_animation_speed(animation_name, 1.0)
				var region := AtlasTexture.new()
				region.atlas = atlas
				region.region = Rect2i(col * spec.cell.x, row * spec.cell.y, spec.cell.x, spec.cell.y)
				frames.add_frame(animation_name, region)
		var error := ResourceSaver.save(frames, spec.output)
		if error != OK:
			push_error("Failed saving " + spec.output + " (error %d)" % error)
		else:
			print("Generated ", spec.output)
	print("2D atlas slicing complete. Review each cell before treating it as production art.")
