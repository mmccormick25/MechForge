extends EnemyCard
class_name EnemyHeavyStrikeCard

func _init():
	name = "Heavy Strike"
	rules = "Deal 20 damage."
	
func play(battle: Battle) -> void:
	battle.player_bot.take_damage(20)
	battle.output_label.text = "Took " + str(20) + " damage."
	print("Took 10 damage.")
