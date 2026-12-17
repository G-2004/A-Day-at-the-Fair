extends Area2D

signal car_hit

@onready var engine_sound = preload("res://Traditional_Assets/Audio/engine_01.ogg")

func _ready() -> void:
	var engine_player = AudioStreamPlayer2D.new()
	engine_player.stream = engine_sound
	add_child(engine_player)
	engine_player.play()
	engine_player.pitch_scale = randf_range(0.9, 1.1)

func _on_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player_car"):
		print("PLAYER CAR HIT!")
		car_hit.emit()
		
		#make it look gone
		visible = false
		$CollisionShape2D.set_deferred("disabled", true)
			
		AudioManager.play_pop() #CHANGE this later
		#remove it
		queue_free()
