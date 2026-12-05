extends CanvasLayer

@onready var end_screen_rect: ColorRect = $EndScreenRect
@onready var result_label: Label = $EndScreenRect/ResultLabel


func show_end_screen(result_message: String, result_color: Color) -> void:
	show() # Makes the CanvasLayer visible
	
	result_label.text = result_message
	result_label.add_theme_color_override("font_color", result_color)
		
	# Fade-in animation using a tween
	end_screen_rect.modulate.a = 0.0
	result_label.modulate.a = 0.0
	
	var tween = create_tween().set_parallel(true)
	tween.tween_property(end_screen_rect, "modulate:a", 1.0, 0.7)
	tween.tween_property(result_label, "modulate:a", 1.0, 0.7)
