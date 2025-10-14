extends Node2D

var startLevel = preload("res://test_level.tscn")

func _on_button_start_pressed() -> void:
	print("new game")
	
	get_tree().change_scene_to_packed(startLevel)
	pass # Replace with function body.


func _on_button_continue_pressed() -> void:
	print("load game")
	pass # Replace with function body.


func _on_button_settings_pressed() -> void:
	print("settings")
	pass # Replace with function body.


func _on_button_quit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
