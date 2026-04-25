extends Node2D

var tile_size := 32
var grid_size := 15
var world_px := tile_size * grid_size

@onready var cam: Camera2D = $Camera2D

func _ready() -> void:
	cam.position = Vector2(world_px, world_px) / 2
	cam.zoom  = Vector2.ONE
