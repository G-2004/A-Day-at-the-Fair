extends Area2D


signal balloon_popped

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			balloon_popped.emit()
			
			#make it look gone
			visible = false
			$CollisionShape2D.disabled = true
			
			AudioManager.play_pop()
			#remove it
			queue_free()
