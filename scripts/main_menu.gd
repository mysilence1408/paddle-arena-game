extends Control

func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://scenes/level.tscn")

func _on_quit_button_pressed():
	if OS.get_name() == "Web":
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	else:
		get_tree().quit()
