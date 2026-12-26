extends Node2D

signal microgame_finished(success)
@export var time_limit := 6
var horse_scene = preload("res://Scenes/Assets/horse.tscn")
var track_scene = preload("res://Scenes/Assets/grass_track.tscn")

var horse1_spr = preload("res://Traditional_Assets/images/horse1.png")
var horse2_spr = preload("res://Traditional_Assets/images/horse2.png")
var horse3_spr = preload("res://Traditional_Assets/images/horse3.png")
var horse4_spr = preload("res://Traditional_Assets/images/horse4.png")
var horse5_spr = preload("res://Traditional_Assets/images/horse5.png")


var finished := false
var player_horse
var horse_move_speeds = [10.0, 13.0, 15.0]
var horse_jump_heights = [3.0, 6.0, 8.0]
var jump_height = 3.0
var horse_moving := false
var controls = [1]
var instruction_text = "MASH"
var move_progress := 0.0
var move_duration := 0.13
var move_start_x := 0.0
var move_start_y := 0.0
var move_distance := 0.0
var npc_horses: Array[Horse] = []
var maximum_needed_time = 0.0

func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	var horse_spawn_x = 60
	var horse_spawn_y = 30 #may need to CHANGE later
	var horse_spacing = 30
	
	var npc_speed_multiplier = 0.8
	var npc_duration_multiplier = 1.15
	var leniency = 1.8

	var map_distance = 260 - horse_spawn_x
	var lowest_move_speed = (map_distance * move_duration * leniency) / time_limit

	horse_move_speeds = [
		lowest_move_speed,
		lowest_move_speed * 1.3,
		lowest_move_speed * 1.5
	]
	var player_worst_speed = horse_move_speeds.min()
	
	for i in range(5):
		var track = track_scene.instantiate()
		var horse = horse_scene.instantiate()
		horse.position = Vector2(horse_spawn_x, horse_spawn_y + i * horse_spacing)
		track.position = Vector2(320/2, (horse_spawn_y + i * horse_spacing)+50 )
		horse.z_index = 5 + ( i * 10 )
		track.z_index = 6 + ( i * 10 )
		add_child(horse)
		add_child(track)
		
		if i == 0:
			player_horse = horse
		else:
			npc_horses.append(horse)
			horse.move_speeds = [
				player_worst_speed * npc_speed_multiplier * 0.75,
				player_worst_speed * npc_speed_multiplier * 0.80,
				player_worst_speed * npc_speed_multiplier * 0.85
			]
			horse.self_move_duration = move_duration * npc_duration_multiplier
			
			match i:
				1:
					horse.get_node("Sprite2D").texture = horse2_spr
				2:
					horse.get_node("Sprite2D").texture = horse3_spr
				3:
					horse.get_node("Sprite2D").texture = horse4_spr
				4:
					horse.get_node("Sprite2D").texture = horse5_spr
				_:
					horse.get_node("Sprite2D").texture = horse1_spr
		if horse == player_horse:
			horse.get_node("Sprite2D").texture = horse1_spr

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") && !finished && !horse_moving:
		move_distance = horse_move_speeds.pick_random()
		horse_moving = true
		move_progress = 0.0
		move_start_x = player_horse.position.x
		move_start_y = player_horse.position.y
		jump_height = horse_jump_heights.pick_random()
		AudioManager.play_clop()
		
	if horse_moving == true:
		move_progress += delta / move_duration
		
		if move_progress >= 1.0:
			move_progress = 1.0
			
		player_horse.position.x = move_start_x + move_distance * move_progress
		
		#point along the arc as based on move_progress # the four is used to make the start and end at 0 and 1 both turn as 0 (might be easier to read if you swap jump_height and -4.0)
		#-4.0 * 0.5^2 will always be one so ta-da # my brain is confusing itself
		var arc = -4.0 * jump_height * (move_progress - 0.5) ** 2 + jump_height
		
		player_horse.position.y = move_start_y - arc
		
	if move_progress >= 1.0:
			horse_moving = false
	if player_horse.position.x >= 260 && !finished:
		finished = true
		microgame_finished.emit(true)

#NPC horses AI
	for horse in npc_horses:
		var move_desire = randi_range(0, 20) #So they don't move frame perfect every time
		if horse.is_moving == false && !horse.is_finished && move_desire == 20:
			horse.self_move_distance = horse.move_speeds.pick_random()
			horse.is_moving = true
			horse.self_move_progress = 0.0
			horse.self_move_start_x = horse.position.x
			horse.self_move_start_y = horse.position.y
			horse.jump_height = horse.jump_heights_array.pick_random()
			AudioManager.play_clop()
		
		if horse.is_moving == true:
			horse.self_move_progress += delta/horse.self_move_duration
			if horse.self_move_progress >= 1.0:
				horse.self_move_progress = 1.0
			horse.position.x = horse.self_move_start_x + horse.self_move_distance * horse.self_move_progress
			var arc = -4.0 * horse.jump_height * (horse.self_move_progress - 0.5) ** 2 + horse.jump_height
			horse.position.y = horse.self_move_start_y - arc
			
		if horse.self_move_progress >= 1.0:
			horse.is_moving = false
			
		if horse.position.x >= 260:
			horse.is_finished = true
			if !finished:
				finished = true
				microgame_finished.emit(false)
				
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
