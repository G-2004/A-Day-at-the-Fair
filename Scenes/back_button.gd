#Resume/back button
extends TextureButton

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_hover_stop)
	
func _pressed() -> void:
	get_parent().get_parent().get_parent().return_from_submenu()
	
func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_parent().get_parent().get_parent().return_from_submenu()
			get_viewport().set_input_as_handled()

func _on_hover() -> void:
	scale = Vector2(1.05, 1.05)
	AudioManager.play_click_pause()

func _on_hover_stop() -> void:
	scale = Vector2(1.0, 1.0)
