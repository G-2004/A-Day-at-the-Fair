extends Node2D

signal wheel_rotated(rotation)

#rotation variables
var dragging = false
var previous_angle: float = 0.0
var angle_delta: float
var grab_offset: float
var rotation_speed = 0.05

var base_rotation = 0


func getMousePos():
	var mouse_pos = get_global_mouse_position()
	return mouse_pos

func set_rotation_speed(speed):
	rotation_speed = speed
	
func _process(delta):
	var mouse_pos = getMousePos()
	var direction = mouse_pos - global_position
	var angle = direction.angle()
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if !dragging:
			previous_angle = angle
			dragging = true
			grab_offset = angle - $WheelSprite.rotation
			
		angle_delta = angle_difference(previous_angle, angle)
		previous_angle = angle
		
		# angle = current mouse angle around wheel center
		# grab_offset = initial grab point taken into account existing rotation
		var target_delta = angle_difference($WheelSprite.rotation, angle - grab_offset)
		var target_rotation = $WheelSprite.rotation +  target_delta
		$WheelSprite.rotation = move_toward($WheelSprite.rotation, target_rotation, rotation_speed * delta)
		#place_gondolas($WheelSprite.rotation)
		wheel_rotated.emit($WheelSprite.rotation)
		check_rotation_change($WheelSprite.rotation)
	else:
		dragging = false

	if dragging == true: # who knows what I was gonna put here
		pass

func check_rotation_change(input_rotation):
	var difference = angle_difference(base_rotation, input_rotation)

	if abs(difference) >= deg_to_rad(11):
		base_rotation = input_rotation
		AudioManager.play_click()
