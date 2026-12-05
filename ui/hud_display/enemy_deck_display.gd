extends Node2D

@onready var enemy_bot: EnemyBot = get_parent().get_node("EnemyBot")
@onready var battle: Battle = get_parent().get_parent().get_parent()

const ENEMY_CARD_DISPLAY_SCENE = preload("res://ui/enemy_card_display/enemy_card_display.tscn")

var current_card_display: EnemyCardDisplay

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Connect signal for top card changing
	enemy_bot.enemy_deck.top_card_changed.connect(_on_top_card_changed)
	
	# 2. Spawn and display the initial top card on launch
	var initial_card = enemy_bot.enemy_deck.get_top_card()
	if initial_card:
		_spawn_enemy_card_display(initial_card)
	

# Helper function to handle spawning and replacing the display
func _spawn_enemy_card_display(card: EnemyCard) -> void:
	# Clean up old display if it exists
	if current_card_display and current_card_display.is_inside_tree():
		current_card_display.queue_free()
		
	# Instantiate the scene
	var new_display = ENEMY_CARD_DISPLAY_SCENE.instantiate()
	add_child(new_display)
	
	# Pass the card data to the display
	new_display.set_card(card)
	current_card_display = new_display

func _on_top_card_changed(new_card : EnemyCard) -> void:
	
	# Remove old card display. Not just changing text to allow for animations later
	current_card_display.queue_free()
	
	# Instantiate new enemy card display
	var new_display = ENEMY_CARD_DISPLAY_SCENE.instantiate()
	add_child(new_display)
	
	# Set new display for card
	new_display.set_card(new_card)
	# Update card currently being displayed
	current_card_display = new_display
