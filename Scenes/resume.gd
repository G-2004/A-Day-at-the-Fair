#Resume button
extends Button

func _pressed() -> void:
	get_tree().current_scene.resume_game()
