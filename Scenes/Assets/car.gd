extends Node2D

var movement_speed := 0.0
@onready var microgame_scene = get_tree().current_scene.get_node("MG_Bumper_Cars")

func _ready() -> void:
	movement_speed = (320 * 3) / microgame_scene.time_limit
	AudioManager.play_engine_01()

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var direction = mouse_pos - global_position
	if direction.length() > 5.0:
		rotation = direction.angle()
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			global_position += direction.normalized() * movement_speed * delta

func _exit_tree() -> void:
	AudioManager.stop_engine_01()
