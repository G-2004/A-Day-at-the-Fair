extends Node2D
#@onready var timer = $Timer

@export var time_limit := 10.0
var finished := false
var controls = [2]
var instruction_text = "HIT"
signal microgame_finished(success)

func _ready():
	CursorManager.set_cursor("crosshair")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	$ObjectManager/Target.target_hit.connect(_on_target_hit)
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
	
func game_over():
	if !finished:
		microgame_finished.emit(false)
		finished = true
	
func _on_target_hit() -> void:
	if finished == false:
		finished = true
		microgame_finished.emit(true)
