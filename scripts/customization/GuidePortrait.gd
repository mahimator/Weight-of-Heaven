extends Node
class_name GuidePortrait

## GuidePortrait - player-supplied guide portrait customisation (SRS §13).
##
## The player supplies a local image (PNG/JPEG), crops it to a portrait
## frame, and assigns a display name. The image stays on the player's
## device; it is never uploaded. Cosmetic only - does not affect
## character identity, dialogue conditions, or scene logic.

signal portrait_updated(guide_id: String, name: String, portrait_path: String)
signal portrait_error(message: String)

# --- Limits ---
const MAX_FILE_SIZE: int = 5 * 1024 * 1024  # 5 MB
const MAX_DIMENSION: int = 2048
const ALLOWED_EXTENSIONS: Array = ["png", "jpg", "jpeg", "webp"]

var _save_manager: SaveManager

func _ready() -> void:
	_save_manager = get_node("/root/SaveManager")

## Load an image file from the user's device. Returns the Image or null.
func load_image(file_path: String) -> Image:
	var ext = file_path.get_extension().to_lower()
	if not ALLOWED_EXTENSIONS.has(ext):
		portrait_error.emit("Unsupported image format: %s" % ext)
		return null

	var file = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		portrait_error.emit("Cannot open image file: %s" % file_path)
		return null

	var size = file.get_length()
	if size > MAX_FILE_SIZE:
		file.close()
		portrait_error.emit("Image too large: %d bytes (max %d)" % [size, MAX_FILE_SIZE])
		return null
	file.close()

	var img = Image.new()
	var err = img.load(file_path)
	if err != OK or img == null:
		portrait_error.emit("Failed to decode image: %s" % file_path)
		return null

	# Validate dimensions
	if img.get_width() > MAX_DIMENSION or img.get_height() > MAX_DIMENSION:
		portrait_error.emit("Image too large: %dx%d (max %d)" % [img.get_width(), img.get_height(), MAX_DIMENSION])
		return null

	return img

## Crop an image to a rectangular region.
func crop_image(img: Image, rect: Rect2i) -> Image:
	var cropped = Image.new()
	cropped.create_from_image(img, rect)
	return cropped

## Save a portrait image to the game's user data directory.
## Returns the saved path or empty string on failure.
func save_portrait(guide_id: String, img: Image) -> String:
	var save_dir = "user://portraits"
	DirAccess.make_dir_recursive_absolute(save_dir)

	var path = save_dir.path_join("%s.png" % guide_id)
	# Store image data as PNG using FileAccess
	var png_data = img.save_png_to_buffer()
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		portrait_error.emit("Failed to save portrait: %s" % path)
		return ""
	file.store_buffer(png_data)
	file.close()

	return path

## Set guide data (name + portrait path) in SaveManager.
func set_guide_data(guide_id: String, p_name: String, portrait_path: String = "") -> void:
	_save_manager.set_guide_data(guide_id, p_name, portrait_path)
	portrait_updated.emit(guide_id, p_name, portrait_path)

## Get guide data.
func get_guide_data(guide_id: String) -> Dictionary:
	return _save_manager.get_guide_data(guide_id)

## Validate a guide name.
func is_valid_name(p_name: String) -> bool:
	var trimmed = p_name.strip_edges()
	return trimmed.length() > 0 and trimmed.length() <= 50
