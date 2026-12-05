extends Node

class_name MechManager

enum MechType { ERROR, JUNKR, Z3N }

func getMechType(selection_index : int) -> MechType:
	
	match selection_index:
		0:
			return MechType.JUNKR
		1:
			return MechType.Z3N
			
	return MechType.ERROR
