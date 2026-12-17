#Resume/back button
extends TextureButton

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	
func _pressed() -> void:
	get_parent().get_parent().get_parent().return_from_submenu()
	
func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_parent().get_parent().get_parent().return_from_submenu()
			get_viewport().set_input_as_handled()
