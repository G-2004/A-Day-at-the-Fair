extends Node2D

signal microgame_finished(success)

#@onready var timer = $Timer
@onready var balloon_spawns = $balloonSpawnPoints.get_children()
var balloon_total = 0
var balloon_popped = 0
var balloon_scene = preload("res://Scenes/Assets/balloon.tscn")
var big_balloon_scene = preload("res://Scenes/Assets/big_balloon.tscn")
var balloon_positions = [
	# top row
	Vector2(60, 35),
	Vector2(110, 35),
	Vector2(160, 35),
	Vector2(210, 35),
	Vector2(260, 35),

	# mid row
	Vector2(60, 85),
	Vector2(110, 85),
	Vector2(160, 85),
	Vector2(210, 85),
	Vector2(260, 85),

	# bottom row
	Vector2(60, 135),
	Vector2(110, 135),
	Vector2(160, 135),
	Vector2(210, 135),
	Vector2(260, 135)
]
var controls = [2]
var instruction_text = "POP"
@export var time_limit := 10.0
var finished := false

func _ready():
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	var version = randi_range(1, 2)
	#randomize position and number of balloons also spawn them in
	if version == 1:
		balloon_total = randi_range(3, 5)
		for i in range(balloon_total):
			var balloon_slot = randi_range(0, balloon_spawns.size() -1)
			var balloon_coordinates = balloon_spawns.pop_at(balloon_slot)
			var balloon = big_balloon_scene.instantiate()
			balloon.position = balloon_coordinates.position
			balloon.balloon_popped.connect(_on_balloon_popped)
			add_child(balloon)
	else:
		balloon_total = randi_range(3, 5)
		for i in range(balloon_total):
			var balloon_slot = randi_range(0, balloon_spawns.size() -1)
			var balloon_coordinates = balloon_spawns.pop_at(balloon_slot)
			var balloon = balloon_scene.instantiate()
			balloon.position = balloon_coordinates.position
			balloon.balloon_popped.connect(_on_balloon_popped)
			add_child(balloon)
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	if success:
		sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	else:
		sprite.texture = preload("res://Traditional_Assets/images/cutscenes/oopsie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)

func game_over():
	if !finished:
		microgame_finished.emit(false)
		finished = true

func _on_balloon_popped() -> void:
	balloon_popped += 1

	if balloon_popped >= balloon_total && !finished:
		microgame_finished.emit(true)
