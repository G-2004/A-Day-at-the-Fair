extends Area2D

signal car_hit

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
