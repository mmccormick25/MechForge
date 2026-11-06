extends Node2D

@onready var battle: Battle = get_parent()
@onready var conveyor_canvas = $ConveyorCanvas
@onready var slot_0 = $Slot0
@onready var slot_1 = $Slot1
@onready var slot_2 = $Slot2
@onready var slot_3 = $Slot3
@onready var deck_spawn = $DeckSpawn
@onready var scrap_marker = $ScrapMarker

const CARD_DISPLAY_SCENE = preload("res://ui/card_display/card_display.tscn")

func _ready() -> void:
	battle.conveyor.card_added.connect(_spawn_card_display)
	battle.conveyor.card_moved.connect(_on_card_moved)
	battle.conveyor.card_scrapped.connect(_on_card_scrapped)
	battle.conveyor.card_to_top_deck.connect(_on_card_to_top_deck)
	battle.card_played.connect(_on_card_played)

func _spawn_card_display(card : Card, slot : int):
	# Create new card_display scene
	var new_card_display = CARD_DISPLAY_SCENE.instantiate()
	# Set slot num
	new_card_display.slot_num = slot
	# Set battle controller (for passing signal)
	new_card_display.battle = battle
	# Set z index to display above conveyor
	new_card_display.z_index = 5
	
	# Assigning card display to card
	card.card_display = new_card_display
	
	
	# Connect clicked signal
	# new_card_display.card_clicked.connect(BattleController._on_card_clicked)
	# Add to tree
	conveyor_canvas.add_child(new_card_display)
	
	# Set card to be displayed
	new_card_display.set_card(card)
	
	# Set initial spawn position to deck
	new_card_display.global_position = deck_spawn.global_position
	
	# Position in conveyor (TEMP)
	var new_position : Vector2
	match slot:
		0:
			new_position = slot_0.position
		1:
			new_position = slot_1.position
		2:
			new_position = slot_2.position
		3:
			new_position = slot_3.position
	#new_card_display.position = position + new_position
	
	var tween = create_tween()
	tween.tween_property(new_card_display, "position", position + new_position, 2)
	
func _on_card_moved(card_display : CardDisplay, new_slot : int):
	card_display.slot_num = new_slot
	
	var new_position : Vector2
	match new_slot:
		0:
			new_position = slot_0.position
		1:
			new_position = slot_1.position
		2:
			new_position = slot_2.position
		3:
			new_position = slot_3.position
	
	var tween = create_tween()
	tween.tween_property(card_display, "position", position + new_position, 2)
	
func _on_card_played(card: Card, slot: int):
	var card_display = card.card_display
	if card_display and card_display.is_inside_tree():
		card_display.queue_free()
		
func _on_card_scrapped(card: Card, slot: int):
	var card_display = card.card_display
	
	# Position over scrap pile card needs to be moved to
	var new_position = scrap_marker.position
	
	var tween = create_tween()
	tween.tween_property(card_display, "position", position + new_position, 2)
	
	tween.tween_callback(card_display.queue_free)
	
func _on_card_to_top_deck(card_display : CardDisplay):
	if card_display and card_display.is_inside_tree():
		card_display.queue_free()
	
	
