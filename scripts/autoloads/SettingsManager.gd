extends Node
class_name SettingsManager

## SettingsManager - persistent game settings with safe defaults.
##
## Reads/writes to engine settings (ProjectSettings) so values survive
## sessions across platforms. Categories:
##   audio: master/music/ambience/sfx volume (0.0-1.0)
##   display: windowed/fullscreen, resolution
##   quality: preset (low/medium/high)
##   crt: mode (clean/retro/crt), intensity
##   camera: sensitivity, inversion
##   accessibility: subtitles, text size
##
## Values are cached in memory and synced to ProjectSettings on change.
## Call save_to_disk() to persist; settings are also saved on scene tree exit.

enum CrtMode { CLEAN, RETRO, CRT }
enum QualityPreset { LOW, MEDIUM, HIGH }

var audio: Dictionary = {
	"master": 1.0,
	"music": 0.8,
	"ambience": 0.7,
	"sfx": 0.9
}
var display: Dictionary = {
	"fullscreen": false,
	"width": 1280,
	"height": 720
}
var quality: int = 1  # QualityPreset.MEDIUM
var crt_mode: int = 0  # CrtMode.CLEAN
var crt_intensity: float = 0.5
var camera_sensitivity: float = 1.0
var camera_invert_y: bool = false
var subtitles_enabled: bool = true
var subtitle_text_size: float = 1.0

const SETTINGS_PREFIX: String = "user/settings/"

func _ready() -> void:
	_load_from_project_settings()

func _exit_tree() -> void:
	save_to_disk()

func _load_from_project_settings() -> void:
	audio["master"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "audio/master", 1.0)
	audio["music"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "audio/music", 0.8)
	audio["ambience"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "audio/ambience", 0.7)
	audio["sfx"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "audio/sfx", 0.9)
	display["fullscreen"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "display/fullscreen", false)
	display["width"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "display/width", 1280)
	display["height"] = ProjectSettings.get_setting(SETTINGS_PREFIX + "display/height", 720)
	quality = int(ProjectSettings.get_setting(SETTINGS_PREFIX + "quality/preset", 1))
	crt_mode = int(ProjectSettings.get_setting(SETTINGS_PREFIX + "crt/mode", 0))
	crt_intensity = ProjectSettings.get_setting(SETTINGS_PREFIX + "crt/intensity", 0.5)
	camera_sensitivity = ProjectSettings.get_setting(SETTINGS_PREFIX + "camera/sensitivity", 1.0)
	camera_invert_y = ProjectSettings.get_setting(SETTINGS_PREFIX + "camera/invert_y", false)
	subtitles_enabled = ProjectSettings.get_setting(SETTINGS_PREFIX + "accessibility/subtitles", true)
	subtitle_text_size = ProjectSettings.get_setting(SETTINGS_PREFIX + "accessibility/subtitle_size", 1.0)

	# Apply audio bus volumes immediately
	_apply_master_volume()

func save_to_disk() -> void:
	ProjectSettings.set_setting(SETTINGS_PREFIX + "audio/master", audio["master"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "audio/music", audio["music"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "audio/ambience", audio["ambience"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "audio/sfx", audio["sfx"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "display/fullscreen", display["fullscreen"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "display/width", display["width"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "display/height", display["height"])
	ProjectSettings.set_setting(SETTINGS_PREFIX + "quality/preset", quality)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "crt/mode", crt_mode)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "crt/intensity", crt_intensity)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "camera/sensitivity", camera_sensitivity)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "camera/invert_y", camera_invert_y)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "accessibility/subtitles", subtitles_enabled)
	ProjectSettings.set_setting(SETTINGS_PREFIX + "accessibility/subtitle_size", subtitle_text_size)
	ProjectSettings.save()

func set_audio(category: String, value: float) -> void:
	audio[category] = clamp(value, 0.0, 1.0)
	_apply_master_volume()

func _apply_master_volume() -> void:
	# Linear 0..1 -> dB, with -80 dB floor
	var linear = audio["master"]
	if linear <= 0.0:
		AudioServer.set_bus_volume_db(0, -80.0)
		return
	AudioServer.set_bus_volume_db(0, 20.0 * log(linear) / log(10.0))

