extends CanvasLayer

@onready var battle: Battle = get_parent()
@onready var scrap_card_displays = $ScrapCardDisplays
@onready var go_back_button = $EndScreenRect/GoBackButton

const CARD_DISPLAY_SCENE = preload("res://ui/card_display/card_display.tscn")

func _ready() -> void:
	go_back_button.pressed.connect(_on_back_button_pressed)

func clear_scrap():
	for card_display in scrap_card_displays.get_children():
		card_display.queue_free()

func populate_scrap():
	# Count of scrap cards displayed
	var cards_displayed = 0
	# Y-offset to display cards at
	var y_offset = 250
	# X-offset to display cards at
	var x_offset = 400
	# for each card in scrap pile
	for card in battle.scrap_pile.scrap_cards:
		# Create new card_display scene
		var new_card_display = CARD_DISPLAY_SCENE.instantiate()
		# Set battle controller (for passing signal)
		new_card_display.battle = battle
		# Set z index to display above conveyor
		new_card_display.z_index = 101
		
		scrap_card_displays.add_child(new_card_display)
		
		# Set card to be displayed
		new_card_display.set_card(card)

		# Set initial spawn position to deck
		new_card_display.global_position = Vector2(x_offset, y_offset)
		
		# Increase card displayed
		cards_displayed += 1
		# Increase offset for next card
		x_offset += 300
		# Reset to next row if enough cards displayed
		if cards_displayed == 5:
			y_offset = 750
			x_offset = 250
		
func _on_back_button_pressed():
	# Clear scrap pile
	clear_scrap()
	# Exit out of scrap screen
	self.visible = false

	
