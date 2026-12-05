extends Card
class_name SlagShotCard

func _init():
	name = "Slag Shot"
	rules = "Deal 10 damage.\nAdd a Junk Card to\nyour scrap pile."
	cost = 1
	
func play(battle: Battle, slot_index: int) -> void:
	# Deal damage to enemy
	battle.enemy_bot.take_damage(10)
	# Add junk to scrap
	battle.scrap_pile.add_to_scrap(JunkCard.new())
