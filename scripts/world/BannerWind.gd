extends Node3D
class_name BannerWind

## Lightweight wind response for the Kajalvan tutorial banner.
## The banner sways continuously, with occasional stronger gusts.

@export var sway_degrees: float = 5.0
@export var gust_degrees: float = 2.5
@export var cycle_speed: float = 1.15
@export var gust_speed: float = 2.4

var _base_rotation: Vector3
var _time: float = 0.0

func _ready() -> void:
	_base_rotation = rotation

func _process(delta: float) -> void:
	_time += delta
	var sway := sin(_time * cycle_speed) * sway_degrees
	var gust := sin(_time * gust_speed) * gust_degrees
	rotation = _base_rotation + Vector3(deg_to_rad(sway + gust), 0.0, deg_to_rad(sway * 0.35))
