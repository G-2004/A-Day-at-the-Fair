extends Node2D

signal microgame_finished(success)
@export var time_limit := 2.0

@onready var wheel = $FerrisWheel

#gondola variables
var wheel_radius = 57.5
var gondola_count = 8
var gondola_scene = preload("res://Scenes/Assets/gondola.tscn")
var open_gondola_spr = preload("res://Traditional_Assets/images/gond_open.png")
var goal_gondola: int
var finished := false
var controls = [2]
var instruction_text = "GET ON"
var goal_angle = PI / 2

func _ready():
	CursorManager.set_cursor("pointer")
	
	wheel.wheel_rotated.connect(place_gondolas)
	wheel.wheel_rotated.connect(check_goal)
	$GondolaHolder.position = wheel.position
	goal_gondola = randi_range(0, gondola_count -1)
	
	#avoid starting with bottom gondolas
	if gondola_count > 2:
		if goal_gondola == gondola_count/4: #CHANGE THIS TO DETECT IF ALREADY IN GOAL THEN ATTEMPT TO LOOP BACKWARDS ONE TO A HOPEFULLY VALID GONDOLA
			goal_gondola = goal_gondola - 1
		
	for i in gondola_count:
		var gondola = gondola_scene.instantiate()
		$GondolaHolder.add_child(gondola)
		if i == goal_gondola:
			gondola.get_node("pivot/Gondola_SPR").texture = open_gondola_spr
	place_gondolas(0.0)
	
	var rotation_speed = (PI / time_limit * 2.4)# 180 degree rotation (PI radians) / max allowed time plus some room for error. speed = distance/time Phymsmics*
	$FerrisWheel.set_rotation_speed(rotation_speed)

func place_gondolas(wheel_rotation):
	var gondolas = $GondolaHolder.get_children()
	for i in gondolas.size():
		var gondola = gondolas[i]
		var base_angle = i * (2 * PI / gondola_count)
		var current_angle = base_angle + wheel_rotation
		var offset = Vector2.from_angle(current_angle) * wheel_radius
		gondola.position = offset

func check_goal(wheel_rotation):
	var current_goal_angle = goal_gondola * (2 * PI / gondola_count) + wheel_rotation
	var difference = abs(angle_difference(current_goal_angle, goal_angle))
	if difference < 0.1 && finished == false:
		$FerrisWheel.set_rotation_speed(0)
		if !finished:
			finished = true
			microgame_finished.emit(true)

func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)

func end_game():
	if !finished:
		finished = true
		microgame_finished.emit(false)
#func _process(delta: float) -> void:
#	check_goal()

# Phymsmics*
# Phymsmics is not a real word. This is me amusing my monkey brain.
