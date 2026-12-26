extends TextureButton

func _on_pressed() -> void:
	var _tree = Engine.get_main_loop() as SceneTree
	var manager = _tree.current_scene
	if manager.has_node("Transition"):
		manager.get_node("Transition").cancelled = true
	_tree.paused = false
	_tree.call_deferred("change_scene_to_file", "res://Scenes/microgame_manager.tscn")

func _ready():
	mouse_entered.connect(_on_hover)
	mouse_exited.connect(_on_hover_stop)

func _on_hover() -> void:
	scale = Vector2(1.05, 1.05)
	AudioManager.play_click_pause()

func _on_hover_stop() -> void:
	scale = Vector2(1.0, 1.0)
 
