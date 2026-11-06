extends Sprite2D

@export var scroll_speed: float = 40.0

func _process(delta: float) -> void:
	# This slides the texture coordinates inside the region window
	region_rect.position.x -= scroll_speed * delta
