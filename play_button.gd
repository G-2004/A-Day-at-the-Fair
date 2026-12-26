extends TextureButton


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/microgame_manager.tscn")

func _ready():
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_hover_stop)
	
func _on_hover() -> void:
	scale = Vector2(1.05, 1.05)
	AudioManager.play_click()


func _on_hover_stop() -> void:
	scale = Vector2(1.0, 1.0)
