extends Node2D

signal microgame_finished(success)

@export var time_limit := 7.0

var finished := false
var strength_input := 0.0
var sweet_spot := 50.0
var controls = [1]
var instruction_text = "STRIKE"
var max_width := 320.0
var max_height := 180
var strength_increments := 0
@onready var sweet_visual := $HitZone

func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	sweet_spot = randi_range(20 , 80) #CHANGE as needed
	sweet_visual.position.x = 320 * (sweet_spot / 100) - 20
	
	var color = sweet_visual.color
	color.a = 200.0 / 255.0 #alpha channel
	sweet_visual.color = color
	$Hammer.rotate_hammer(strength_input)
	strength_increments = (100 / time_limit) * 1.1 #CHANGE?

func _process(delta: float) -> void:
	$BarFill.size.x = max_width * (strength_input / 100.0)
	#$BarFill.size.y = max_height * (strength_input / 100.0) # was being used to verify canvas size
	if Input.is_action_pressed("ui_accept") && !finished:
		strength_input += strength_increments * delta #CHANGE make relative to per second not every frame
		$Hammer.rotate_hammer(strength_input)
	if strength_input >= 100.0:
		strength_input = 100.0
	var half_zone_percent = (sweet_visual.size.x / max_width) * 50.0 #50 = *100/2
	var upper_bound = sweet_spot + half_zone_percent
	var lower_bound = sweet_spot - half_zone_percent
	if Input.is_action_just_released("ui_accept") && !finished:
		if strength_input >= lower_bound && strength_input <= upper_bound:
			microgame_finished.emit(true)
		$Hammer.slam_hammer()
		finished = true
		if strength_input < lower_bound || strength_input > upper_bound:
			game_over()

func game_over():
	finished = true
	microgame_finished.emit(false)

func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
