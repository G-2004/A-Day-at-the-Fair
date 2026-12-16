extends AnimatedSprite2D #TicketTimer

func _process(delta):
	if Input.is_action_just_pressed("ui_right"):
		frame = min(frame + 1, sprite_frames.get_frame_count(animation) - 1)

	if Input.is_action_just_pressed("ui_left"):
		frame = max(frame - 1, 0)
