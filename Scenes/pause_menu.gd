extends Control

func _ready():
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED

func _input(event):
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			get_parent().resume_game()
			# If I've brained this correctly this stops the newly resumed game from also reading the escape key press...
			# ...which would pause the game again. Meaning basically nothing happened without it.
			get_viewport().set_input_as_handled()
			
func resume_game():
	get_parent().resume_game()
