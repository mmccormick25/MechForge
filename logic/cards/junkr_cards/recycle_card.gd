extends Card
class_name RecycleCard

func _init():
	name = "Recycle"
	rules = "Play 2 cards from\nyour scrap pile\nat random."
	cost = 1
	
func play(battle: Battle, slot_index: int) -> void:
	# Get a random card from scrap pile
	var random_scrapped_card_1 = battle.scrap_pile.get_random_card()
	# If first card was found then remove it to avoid it being chosen again
	if random_scrapped_card_1 != null:
		battle.scrap_pile.remove_card(random_scrapped_card_1)
	
	# Get a second random card
	var random_scrapped_card_2 = battle.scrap_pile.get_random_card()
	# If second card was found remove it from scrap pile
	if random_scrapped_card_2 != null:
		battle.scrap_pile.remove_card(random_scrapped_card_2)
	
	# Play cards if they were found
	if random_scrapped_card_1 != null:
		random_scrapped_card_1.play(battle, slot_index)
	if random_scrapped_card_2 != null:
		random_scrapped_card_2.play(battle, slot_index)
