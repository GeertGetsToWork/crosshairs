extends Control

func _on_button_home_pressed() -> void:
	print('button home')
	var mainMenu = load("res://starting_screen.tscn")
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	get_tree().change_scene_to_packed(mainMenu)
	pass # Replace with function body.


func _on_button_new_pressed() -> void:
	print('button new')
	var nextLevel = load("res://test_level.tscn")
	get_tree().paused = false
	get_tree().change_scene_to_packed(nextLevel)
	pass # Replace with function body.
