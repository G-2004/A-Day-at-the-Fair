extends AnimatedSprite2D

func _ready() -> void:
	sprite_frames.set_animation_loop("struggle", true)
	play("struggle")
