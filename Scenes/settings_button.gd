extends TextureButton

var pause_menu_scene = preload("res://Scenes/pause_menu.tscn")
var settings_menu_scene = preload("res://Scenes/settings_menu.tscn")

func _on_pressed() -> void:
	var settings_menu = settings_menu_scene.instantiate()
	get_tree().current_scene.add_child(settings_menu)
	if get_tree().current_scene.name == "MainMenu":
		settings_menu.position.x = -140
	else:
		#hide and disable normal pause menu
		var pause_menu = get_tree().current_scene.get_node("PauseMenu")
		pause_menu.process_mode = Node.PROCESS_MODE_DISABLED
		pause_menu.visible = false
		
	#the variable
	get_tree().current_scene.paused = true
	#actually pause
	get_tree().paused = true
