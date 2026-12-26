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

func _ready():
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_hover_stop)

func _on_hover() -> void:
	scale = Vector2(1.05, 1.05)
	AudioManager.play_click_pause()

func _on_hover_stop() -> void:
	scale = Vector2(1.0, 1.0)
