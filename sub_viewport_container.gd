extends SubViewportContainer

func _ready() -> void:
	resized.connect(_on_resized)
	_on_resized()

func _on_resized() -> void:
	var base := 480.0
	
	var parent_size: Vector2 = get_parent().size # need computed size after aspect does its thing
	var available: float = min(parent_size.x, parent_size.y)
	
	var raw_scale: float = available / base
	
	var scale: float = floor(raw_scale * 2.0) / 2.0
	scale = max(scale, 1.0)
	
	var final_size: float = base * scale
	
	custom_minimum_size = Vector2(final_size, final_size)
