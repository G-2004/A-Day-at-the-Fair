extends Node2D

signal microgame_finished(success)

@export var time_limit := 10.0
@onready var player = $car

var car_obs = preload("res://Scenes/Assets/car_obstacle.tscn")
var car_positions = [
	# top row
	Vector2(60, 35),
	Vector2(110, 35),
	Vector2(160, 35),
	Vector2(210, 35),
	Vector2(260, 35),

	# mid row
	Vector2(60, 85),
	Vector2(110, 85),
	#Vector2(160, 85), Overlaps with player car
	Vector2(210, 85),
	Vector2(260, 85),

	# bottom row
	Vector2(60, 135),
	Vector2(110, 135),
	Vector2(160, 135),
	Vector2(210, 135),
	Vector2(260, 135)
]
var total_cars := 0
var cars_hit := 0
var controls = [2]
var instruction_text = "BUMP"
var finished = false

func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	total_cars = randi_range(1, 4)
	for i in range(total_cars):
		var car = car_obs.instantiate()
		var car_slot = randi_range(0, car_positions.size() -1)
		var car_coordinates = car_positions.pop_at(car_slot)
		car.position = car_coordinates
		car.car_hit.connect(_on_car_hit)
		add_child(car)

func _on_car_hit():
	cars_hit += 1
	if cars_hit >= total_cars && !finished:
		finished = true
		microgame_finished.emit(true)

func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
	
func game_over():
	if !finished:
		finished = true
		microgame_finished.emit(false)
