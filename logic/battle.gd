extends Node

class_name Battle

@onready var output_label = $HUD/OutputLabel
@onready var enemy_bot = $HUD/FightDisplay/EnemyBot
@onready var player_bot = $HUD/FightDisplay/PlayerBot
@onready var heat_gague = $HUD/BottomBar/HeatGague
@onready var scrap_button = $HUD/BottomBar/ScrapButton

@onready var end_screen = $EndScreen
@onready var scrap_screen = $ScrapScreen

signal card_played(card : Card, slot : int)

# --- References to game systems ---
var conveyor: Conveyor
var scrap_pile: ScrapPile
var deck: Deck

var mech_manager: MechManager
var mech_type: MechManager.MechType 

# Controls whether to block player inputs or not
var is_game_over: bool = false

# This runs before _ready of child nodes
func _enter_tree() -> void:
	# Create new mech manager
	mech_manager = MechManager.new()
	# Assign mech type based on selection index from selection scene
	mech_type = mech_manager.getMechType(SceneSwitcher.selection_index)
	
	# Create and shuffle deck
	deck = Deck.new(mech_type)
	deck.shuffle()
	
	scrap_pile = ScrapPile.new()
	conveyor = Conveyor.new(4)

# This runs after _ready of child nodes
func _ready() -> void:
	
	scrap_button.pressed.connect(_on_scrap_pressed)
	
	player_bot.game_over.connect(_on_game_over)
	enemy_bot.game_over.connect(_on_game_over)
	scrap_pile.update_scrap_count.connect(_on_update_scrap_count)
	
	conveyor.add_test_cards()

# ---------------------------------------------------------
# Take player turn
# ---------------------------------------------------------
func play_card(selection: int) -> void:
	#Old code to print hand in console
	#print("")
	#conveyor.print_hand()
	#print("SELECTED: " + str(selection))
	
	# Ignore player input if game is over
	if is_game_over:
		return

	# If selection < 0 → player ended turn
	if selection < 0:
		end_turn()
		return

	# Bounds + null check
	if selection < conveyor.conveyor_cards.size():
		var card_to_play = conveyor.conveyor_cards[selection]

		if card_to_play:
			# If heat gague too full to play card
			if (heat_gague.heat_level + card_to_play.cost > 3):
				output_label.text = "Heat too high!"
				return
				
			# Increase heat by cost amount
			heat_gague.increase_heat(card_to_play.cost)
			
			# PLAY CARD
			# Remove from conveyor
			conveyor.conveyor_cards[selection] = null
			# Play card
			emit_signal("card_played", card_to_play, selection)
			card_to_play.play(self, selection)
			# Add card to scrap
			scrap_pile.add_to_scrap(card_to_play)
			

	# Print updated conveyor
	conveyor.print_hand()
	
	


# ---------------------------------------------------------
# Scraps the next card (rightmost non-null or deck fallback)
# ---------------------------------------------------------
func scrap_next_card():
	# Try to find card to scrap from hand
	var scrapped := conveyor.remove_rightmost_card()
	# Scrap from deck if card not found
	if scrapped == null:
		scrapped = deck.remove_top_card()

	# Add found card to scrap
	scrap_pile.add_to_scrap(scrapped)

	print("Scrapped Rightmost Card")
	conveyor.print_hand()


# ---------------------------------------------------------
# Shift conveyor by steps
# ---------------------------------------------------------
func shift_conveyor(steps: int):
	conveyor.shift(steps, deck, scrap_pile)

# ---------------------------------------------------------
# End turn logic
# ---------------------------------------------------------
func end_turn():
	#print("\n-- END TURN --")
	
	# Ignore player input if game is over
	if is_game_over:
		return

	# Reset heat to 0
	heat_gague.reset_heat()

	# Scrap rightmost card
	scrap_next_card()
	# Move cards to end of conveyor
	conveyor.smush_cards_to_right()
	# Refill conveyor from deck
	conveyor.draw_to_full(deck)
	
	# Enemy bot's turn
	enemy_bot.take_turn(self)
	

# Display end screen when player or enemy dies
func _on_game_over(result_message: String, result_color: Color) -> void:
	is_game_over = true
	end_screen.show_end_screen(result_message, result_color)
	
func _on_update_scrap_count(scrap_count: int) -> void:
	scrap_button.text = "Scrap\n" + "(" + str(scrap_count) + ")"
	
func _on_scrap_pressed() -> void:
	scrap_screen.populate_scrap()
	scrap_screen.visible = true
	
