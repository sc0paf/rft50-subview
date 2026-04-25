extends Control

@onready var subviewport: SubViewport = $HBoxContainer/SubViewportContainer/SubViewport
@onready var subview_container: SubViewportContainer = $HBoxContainer/SubViewportContainer

const render_base := Vector2i(480, 480)

func _ready() -> void:
	subviewport.size = render_base
	subview_container.stretch = true
	
	get_viewport().size_changed.connect(_on_window_resized)
	_on_window_resized()
	
func _on_window_resized() -> void:
	var height := get_viewport().get_visible_rect().size.y
	
	subview_container.custom_minimum_size = Vector2(height, height)
