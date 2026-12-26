extends Node2D

signal microgame_finished(success)
@export var time_limit := 10.0

@onready var ball = $Fishball

var finished := false
var controls = [2]
var instruction_text = "THROW IN"
func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	var arc_duration = time_limit/2
	var leniency = 0.5 #lower is more lenient. higher than one will literally make it impossible
	ball.throw_duration = arc_duration * leniency
	
	ball.ballinbowl.connect(win)
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
	
func win():
	if !finished:
		finished = true
		microgame_finished.emit(true)

func end_game():
	if !finished:
		finished = true
		microgame_finished.emit(false)
