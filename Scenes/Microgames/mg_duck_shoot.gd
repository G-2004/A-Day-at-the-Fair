extends Node2D
#@onready var timer = $Timer

@export var time_limit := 10.0

@onready var crosshair_scene = preload("res://Scenes/Assets/gun_crosshair.tscn")
@onready var duck_spawnpoints = $Spawnpoints.get_children()
@onready var duck_scene = preload("res://Scenes/Assets/duck.tscn")

signal microgame_finished(success)
var controls = [2]
var instruction_text = "SHOOT"
var finished := false

func _ready():
	CursorManager.set_cursor("crosshair")
	
	#var crosshair = crosshair_scene.instantiate()
	#crosshair.z_index = 120
	#add_child(crosshair)
	#Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	var target = duck_scene.instantiate()
	var target_slot = randi_range(0, duck_spawnpoints.size() - 1)
	var target_pos = duck_spawnpoints.pop_at(target_slot)
	target.position = target_pos.position
	
	#target.inverted_movement = true
	target.inverted_movement = target_slot != 1 #Should invert movement when not middle row (check Spawnpoints node ordering)
	match target_slot:
		0: target.z_index = -5
		1: target.z_index = 45
		2: target.z_index = 55
	target.duck_shot.connect(_on_duck_duck_shot)
	add_child(target)
	#hides excess duck sprite
	var cutoff_position = target_pos.get_global_transform_with_canvas().origin.y + 30
	target.set_cutoff(cutoff_position)
		
func _process(delta: float) -> void:
	pass
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
	
func game_over():
	if !finished:
		microgame_finished.emit(false)
		finished = true
	
func _on_duck_duck_shot() -> void:
	if !finished:
		microgame_finished.emit(true)
		finished = true

#when the microgame is over reset cursor visible
func _exit_tree():
	pass
	#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
