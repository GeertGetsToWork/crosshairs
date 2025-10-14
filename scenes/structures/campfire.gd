extends Area2D

var currentlyHeating : bool = false

func _on_area_entered(area: Area2D) -> void:
	if(area.is_in_group("npc")):
		currentlyHeating = true
		$heat_area.currentlyHeating = true
		$Sprite2D.frame = 2
	pass # Replace with function body.

func _on_heat_area_area_exited(area: Area2D) -> void:
	if($heat_area.check_usage() == true):
		return
	currentlyHeating = false
	$heat_area.currentlyHeating = false
	$Sprite2D.frame = 0
	pass # Replace with function body.
