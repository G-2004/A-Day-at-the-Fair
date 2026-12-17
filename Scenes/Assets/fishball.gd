extends Area2D
signal ballinbowl()
var thrown := false
var throw_progress := 0.0
var throw_duration := 1.0
var throw_start_position := Vector2.ZERO
#move distance as set here is the location of the first bounce (the balls starting position is added to this)
var move_distance := 120.0
var arc_height := 100
var bounce_count := 0
var win_allowed := false

@onready var bowl = get_parent().get_node("Fishbowl")
@onready var scene = get_parent()

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	if thrown == false:
		position.y = mouse_pos.y
	if thrown:
		throw_progress += delta / throw_duration
		
		if throw_progress >= 1.0 && bounce_count == 0:
			throw_progress = 0.0
			move_distance =  bowl.position.x - position.x
			throw_start_position = position
			bounce_count += 1
			AudioManager.play_pong_bounce()
		elif throw_progress >= 1.0 && bounce_count >= 1:
			throw_progress = 0.0
			move_distance =  100 + position.x
			throw_start_position = position
			bounce_count += 1
		if throw_progress >= 0.9 && bounce_count >= 1:
			win_allowed = true
		else:
			win_allowed = false
			
		position.x = throw_start_position.x + (move_distance * throw_progress)
		var arc = -4.0 * arc_height * (throw_progress - 0.5) ** 2 + arc_height
		position.y = throw_start_position.y - arc
		
		if win_allowed:
			for area in get_overlapping_areas():
				if area.is_in_group("bowls") && win_allowed == true:
					ballinbowl.emit()
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT && event.pressed && !thrown:
			thrown = true
			throw_progress = 0.0
			throw_start_position = position
			
func _on_area_entered(area: Area2D) -> void:
	pass
