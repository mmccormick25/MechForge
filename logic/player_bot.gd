extends Node2D

@onready var battle: Battle = get_parent().get_parent().get_parent()
@onready var bot_texture = $PlayerBotTexture
@onready var health_label = $HealthBackgroundTexture/HealthNumberLabel
@onready var health_rect = $HealthBackgroundTexture/HealthRect
@onready var bot_explosion_sprite = $BotExplosionSprite

signal game_over(result_message: String, result_color: Color)

var bot_name : String
var max_health : int = 100
var bot_health : int = max_health

# Store initial size of health rect
var max_rect_width : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	# Set max size to initial health rect size
	max_rect_width = health_rect.size.x
	
	# Set health and texture based on selected mech
	if battle.mech_type == 1:
		bot_health = 100
		bot_texture.texture = load("res://assets/images/mechs/JUNKRArt.png")
		bot_texture.scale = Vector2(0.9, 0.9)
	if battle.mech_type == 2:
		bot_health = 90
		bot_texture.texture = load("res://assets/images/mechs/Z3NArt.png")
		bot_texture.scale = Vector2(0.9, 0.9)
	
	

	
	# Display initial health
	health_label.text = str(bot_health)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func take_damage(dmg: int) -> void:
	bot_health -= dmg
	
	if bot_health <= 0:
		bot_health = 0
		destroy_player_bot()
	
	health_label.text = str(bot_health)
	
	update_health_bar()
	
func destroy_player_bot() -> void:
	# Play bot explosion animation and wait until finished
	bot_explosion_sprite.visible = true
	bot_explosion_sprite.play()
	await bot_explosion_sprite.animation_finished
	
	# Emit signal that player has lost
	game_over.emit("You Lost!", Color.RED)
	
	
func update_health_bar() -> void:
	if not health_rect:
		return
		
	# Calculate current health percentage (e.g., 70 health / 100 max = 0.7)
	var health_percentage = float(bot_health) / float(max_health)
	
	# Scale the width directly based on remaining health
	health_rect.size.x = max_rect_width * health_percentage
