extends Area2D

var currentlyHeating : bool = false

func check_usage():
	var checkList = get_overlapping_areas()
	#print(checkList)
	for i in len(checkList):
		if(checkList[i].is_in_group("npc")):
			return true
	return false
