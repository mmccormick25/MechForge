extends Control

@export var scroll_duration: float = 1.0

@onready var character_hbox: HBoxContainer = $ClipContainer/CharacterHBox
@onready var clip_container: Control = $ClipContainer
@onready var left_button: TextureButton = $LeftArrowButton
@onready var right_button: TextureButton = $RightArrowButton
@onready var select_button: TextureButton= $SelectButton

var current_index: int = 0
var max_characters: int = 0
var char_width: float = 0.0
var is_animating: bool = false

func _ready() -> void:
	max_characters = character_hbox.get_child_count()
	
	# Wait for the first frame to ensure size is calculated, or get size directly
	await get_tree().process_frame
	update_layout()
	
	# Connect button signals
	left_button.pressed.connect(_on_left_pressed)
	right_button.pressed.connect(_on_right_pressed)
	select_button.pressed.connect(_on_select_pressed)
	
	update_button_visibility()

func update_layout() -> void:
	# Use the width of the clipping container as the width for each character slot
	char_width = clip_container.size.x
	
			
	# Instantly snap to current position without animation on resize
	character_hbox.position.x = -current_index * char_width

func _on_left_pressed() -> void:
	if is_animating or current_index <= 0:
		return
	current_index -= 1
	scroll_to_character()

func _on_right_pressed() -> void:
	if is_animating or current_index >= max_characters - 1:
		return
	current_index += 1
	scroll_to_character()

func scroll_to_character() -> void:
	is_animating = true
	update_button_visibility()
	
	var target_x = -current_index * char_width
	
	var tween = create_tween().set_parallel(false)
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_CUBIC)
	
	tween.tween_property(character_hbox, "position:x", target_x, scroll_duration)
	
	await tween.finished
	is_animating = false

func update_button_visibility() -> void:
	# Optional: Hide or disable buttons at the ends of the list
	left_button.disabled = (current_index == 0)
	right_button.disabled = (current_index == max_characters - 1)
	
func _on_select_pressed() -> void:
	# print(current_index)
	# Set selected index in global script
	SceneSwitcher.selection_index = current_index
	# Switch to battle scene 
	SceneSwitcher.switch_scene("res://scenes/battle.tscn")
