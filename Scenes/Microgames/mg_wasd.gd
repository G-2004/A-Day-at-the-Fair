extends Node2D

signal microgame_finished(success)

@export var time_limit := 10.0

var finished := false

var input_array_needed := []
var input_array := []
var arrows = []
var input_number = 0
var check = false
var start_x = 160
var spacing = 24
var arrow_scene = preload("res://Scenes/Assets/arrow.tscn")
var controls = [0]
var instruction_text = "MATCH"

func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	var total_inputs = randi_range(1, 4)
	for i in range(total_inputs):
		var input = randi_range(0, 3)
		input_array_needed.append(input)
	
	var width = (input_array_needed.size() - 1) * spacing
	start_x = 160 - width / 2
	for i in range(input_array_needed.size()):
		var arrow = arrow_scene.instantiate()
		arrow.position.x = start_x + i * spacing
		arrow.position.y = 50 #CHANGE this
		var sprite = arrow.get_node("Sprite2D")
		sprite.rotation = input_array_needed[i] * deg_to_rad(-90)
		add_child(arrow)
		arrow.z_index = 110
		arrows.append(arrow)
	arrows[0].position.y -= 10

func _input(event: InputEvent) -> void:
	if event is InputEventKey && !finished:
		check = false
		if !event.pressed:
			return
		#prevents holding key
		if event.echo:
			return
			
		if event.pressed && event.keycode == KEY_W:
			input_array.append(0)
			input_number += 1
			AudioManager.play_struggle(1)
			$SwordStone.play("struggle_up")
		elif event.pressed && event.keycode == KEY_A:
			input_array.append(1)
			input_number += 1
			AudioManager.play_struggle(2)
			$SwordStone.play("struggle_left")
		elif event.pressed && event.keycode == KEY_S:
			input_array.append(2)
			input_number += 1
			AudioManager.play_struggle(3)
		elif event.pressed && event.keycode == KEY_D:
			input_array.append(3)
			input_number += 1
			AudioManager.play_struggle(4)
		
		if input_number <= 0:
			clear_input()
			return
		if input_number >= input_array_needed.size() + 1:
			clear_input()
			return
		
		#on correct input
		if input_array[input_number - 1] == input_array_needed[input_number - 1]:
			check = true
		#on incorrect input
		else:
			AudioManager.play_chunk()
			clear_input()
			
		arrows[input_number - 1].position.y = 50
		if input_number < arrows.size():
			arrows[input_number].position.y -= 10
			
		for i in range(input_array.size()):
			var arrow = arrow_scene.instantiate()
			arrow.get_node("Sprite2D").texture = preload("res://Traditional_Assets/images/arrow_2.png")
			arrow.position.x = start_x + i * spacing
			arrow.position.y = 90 #CHANGE this
			var sprite = arrow.get_node("Sprite2D")
			sprite.rotation = input_array[i] * deg_to_rad(-90)
			$InputHolder.add_child(arrow)
			arrow.z_index = 110
		
		if check == true && input_array.size() == input_array_needed.size():
			microgame_finished.emit(true)
			finished = true

func clear_input():
	arrows[input_number - 1].position.y = 50
	input_number = 0
	input_array = []
	for child in $InputHolder.get_children():
		child.queue_free()

func game_over():
	finished = true
	microgame_finished.emit(false)
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)

#comment below intend for horse microgame
#maybe add some leniency. If your next input would have put 
#you over the line then count as win even though you aren't over the line
