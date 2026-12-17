extends Control

var pause_menu_scene = preload("res://Scenes/pause_menu.tscn")
var settings_menu_scene = preload("res://Scenes/settings_menu.tscn")

var paused := false
var pause_menu

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	AudioManager.play_get_low()

#func _input(event: InputEvent) -> void:
#	if event is InputEventKey:
#		if event.pressed and event.keycode == KEY_ESCAPE && !paused:
#			pause_game("esc")
#		if event.pressed and event.keycode == KEY_M && !paused:
			#m for mute ... unused really
#			pause_game("m")
		
func pause_game(_reason):
	pass
	if paused:
		return
	#print("PAUSING")
	#print("Transition frame before pause: ", $Transition/AnimationPlayer/WipeAnimation.frame)
	#print("Transition animation: ", $Transition/AnimationPlayer/WipeAnimation.animation)
	paused = true
	
	pause_menu = pause_menu_scene.instantiate()
	add_child(pause_menu)
	
	get_tree().paused = true
	CursorManager.set_paused(true)
	#print("Transition frame after pause: ", $Transition/AnimationPlayer/WipeAnimation.frame)

func resume_game():
	if !paused:
		return
	
	paused = false
	get_tree().paused = false
	CursorManager.set_paused(false)
	
	if pause_menu:
		pause_menu.queue_free()
		pause_menu = null
	if has_node("SettingsMenu"):
		get_node("SettingsMenu").queue_free()

func return_from_submenu():
	resume_game()
