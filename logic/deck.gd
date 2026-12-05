
extends RefCounted
class_name Deck

var deck_cards: Array = []

func _init(_mech_type : int):
	add_initial_cards(_mech_type)

func remove_top_card() -> Card:
	if deck_cards.is_empty():
		return null

	return deck_cards.pop_back()

func add_top_card(card: Card) -> void:
	if card != null:
		deck_cards.append(card)
		
func add_initial_cards(mech_type: int) -> void:
	deck_cards = []
	
	match mech_type:
		# Junkr starter deck
		1:
			for i in range(5):
				deck_cards.append(SlagShotCard.new())
				deck_cards.append(JunkCard.new())
		# Z3N starter deck
		2:
			for i in range(10):
				deck_cards.append(HydraulicUppercutCard.new())
		_:
			for i in range(10):
				deck_cards.append(StrikeCard.new())
				
func shuffle() -> void:
	deck_cards.shuffle()
