extends Node2D

class_name EnemyBot

@onready var bot_texture = $EnemyBotTexture
@onready var health_label = $HealthBackgroundTexture/HealthNumberLabel
@onready var health_rect = $HealthBackgroundTexture/HealthRect
@onready var bot_explosion_sprite = $BotExplosionSprite

signal game_over(result_message: String, result_color: Color)

var bot_name : String
var max_health : int = 100
var bot_health : int = max_health
var enemy_deck : EnemyDeck

# Store initial size of health rect
var max_rect_width : float = 0.0

# This runs before _ready of child nodes
func _enter_tree() -> void:
	enemy_deck = EnemyDeck.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Set max size to initial health rect size
	max_rect_width = health_rect.size.x
	
	# Display initial health
	health_label.text = str(bot_health)
	
	# Initialize enemy deck displaying top card
	enemy_deck.emit_signal("top_card_changed", enemy_deck.get_top_card())

func take_turn(battle : Battle) -> void:
	enemy_deck.play_top_card(battle)
	# Wait to show damage after playing enemy card
	await get_tree().create_timer(1.0).timeout
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func take_damage(dmg: int) -> void:
	# Reduce health variable
	bot_health -= dmg
	
	# Destroy bot if health < 0
	if bot_health <= 0:
		bot_health = 0
		destroy_enemy_bot()
	
	# Update health text
	health_label.text = str(bot_health)
	
	update_health_bar()
	
func destroy_enemy_bot() -> void:
	# Play explosion animation and wait for it to finish
	bot_explosion_sprite.visible = true
	bot_explosion_sprite.play()
	await bot_explosion_sprite.animation_finished
	
	# Signal that player won
	game_over.emit("You Won!", Color.GREEN)
	
func update_health_bar() -> void:
	if not health_rect:
		return
		
	# Calculate current health percentage (e.g., 70 health / 100 max = 0.7)
	var health_percentage = float(bot_health) / float(max_health)
	
	# Scale the width directly based on remaining health
	health_rect.size.x = max_rect_width * health_percentage
