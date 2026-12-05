extends Card
class_name JunkCard

func _init():
	name = "Junk"
	rules = "Does nothing."
	cost = 0
	
func play(battle: Battle, slot_index: int) -> void:
	return
