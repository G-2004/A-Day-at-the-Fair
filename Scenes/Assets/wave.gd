extends Node2D

var start_position: Vector2
var time := 0.0

@export var radius := 1.0
@export var speed := 2.0
@export var inverted_wave := false

func _ready():
	start_position = position
	if inverted_wave == true:
		scale.x = -scale.x

func _process(delta):
	time += delta * speed

	if inverted_wave == false:
		position.y = start_position.y + sin(time) * radius
	else:
		position.y = start_position.y + sin(time) * radius * -1
