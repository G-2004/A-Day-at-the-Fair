#Resume button
extends TextureButton

func _pressed() -> void:
	get_tree().current_scene.resume_game()

func _ready():
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_hover_stop)

func _on_hover() -> void:
	scale = Vector2(1.05, 1.05)
	AudioManager.play_click_pause()

func _on_hover_stop() -> void:
	scale = Vector2(1.0, 1.0)
