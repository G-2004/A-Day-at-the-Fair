extends Node2D

var rotation_speed := 28.0
var slam := false

func rotate_hammer(value):
	rotation = deg_to_rad(80.0) - (deg_to_rad(180.0) * (value / 100.0))

func slam_hammer():
	slam = true

func _process(delta):
	if slam:
		rotation += rotation_speed * delta
		
		if rotation >= deg_to_rad(90.0):
			rotation = deg_to_rad(90.0)
			slam = false
