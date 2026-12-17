extends Node

@onready var timer = $Timer
@onready var timer_bar = $TimerBar
@onready var transition_manager = $Transition

var transition = preload("res://Scenes/transition.tscn")

var duck_shoot_mg = preload("res://Scenes/Microgames/mg_duck_shoot.tscn")
var balloon_pop_mg = preload("res://Scenes/Microgames/mg_balloon_pop.tscn")
var ferris_mg = preload("res://Scenes/Microgames/mg_ferris.tscn")
var pause_menu_scene = preload("res://Scenes/pause_menu.tscn")
var settings_menu_scene = preload("res://Scenes/settings_menu.tscn")
var paused := false
var pause_menu
var transition_running := false
var lives = 4
var score = 0
var speed := 1.0
var fresh_array = false
var current_microgame
var prior_game
var microgames = [
	preload("res://Scenes/Microgames/mg_duck_shoot.tscn"), # 0 duck shoot
	preload("res://Scenes/Microgames/mg_balloon_pop.tscn"), # 1 balloon pop
	preload("res://Scenes/Microgames/mg_ferris.tscn"), # 2 Ferriswheel load
	preload("res://Scenes/Microgames/mg_horse_race.tscn"), # 3 Horse race
	preload("res://Scenes/Microgames/mg_bumper_cars.tscn"), # 4 Bumper Cars
	preload("res://Scenes/Microgames/mg_pay_count.tscn"), # 5 Pay Up
	preload("res://Scenes/Microgames/mg_dunk_tank.tscn"), # 6 Dunk Tank
	preload("res://Scenes/Microgames/mg_strength.tscn"), # 7 Strength Test
	preload("res://Scenes/Microgames/mg_fish_bowls.tscn"), # 8 Fish Bowls
	preload("res://Scenes/Microgames/mg_wasd.tscn") # 9 WASD
]
var unplayed_games = []

func _ready():
	timer.timer_finished.connect(_on_timer_finished)
	transition_manager.screen_covered.connect(clear_game)
	transition_manager.prepare_game.connect(prepare_microgame)
	transition_manager.transition_ending.connect(start_microgame)
	score = 1 #Fix later so it can be 0 instead
	lives = 4
	prepare_microgame()
	start_microgame()

func start_microgame():
	add_child(current_microgame)
	timer.start(current_microgame.time_limit)
	
	current_microgame.microgame_finished.connect(_on_microgame_finished)
	
func prepare_microgame():
	#TESTING VER:
	#current_microgame = microgames[0].instantiate()
	
	#NEW VER:
	if unplayed_games.is_empty():
		unplayed_games = microgames.duplicate()
		fresh_array = true
		
	#prevent last played game from being selectable
	if unplayed_games.size() > 1:
		unplayed_games.erase(prior_game)
		
	#select microgame
	var microgame_index = randi_range(0, unplayed_games.size() -1)
		
	#add back last played game after a non-repeat has been selected
	if prior_game != null && fresh_array == true:
		unplayed_games.append(prior_game)
	
	#create/prepare the microgame
	var chosen_microgame = unplayed_games[microgame_index]
	current_microgame = unplayed_games[microgame_index].instantiate()
	unplayed_games.remove_at(microgame_index)
	
	prior_game = chosen_microgame
	fresh_array = false
	#give the transition manager the controls for display
	transition_manager.set_controls(current_microgame.controls, current_microgame.instruction_text)

func _on_microgame_finished(success):
	
	# prevent fail and success from trying to fire at the same time
	if current_microgame == null:
		return
		
	timer.stop() #make sure the timer can't fire after completion and take a life before loading next microgame.
	
	if success:
		AudioManager.play_mg_win()
	else:
		lives -= 1
		AudioManager.play_mg_loss()
	
	#wait for existing transitions to end
	while transition_running == true:
		await get_tree().process_frame
		
	await play_transition()
	speed += 0.05

func _on_timer_finished():
	if current_microgame.has_method("end_game"):
		current_microgame.end_game()
	_on_microgame_finished(false)
	
func play_transition():
	transition_running = true
	print(transition_running)
	await transition_manager.transition(lives, score)
	transition_running = false
	print(transition_running)
	

func game_over():
	timer.stop()
	if current_microgame:
		current_microgame.queue_free()
		current_microgame = null
		
	print("GAME OVER")
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
	
func clear_game():
	current_microgame.queue_free()
	current_microgame = null
	
	if lives <= 0:
		game_over()
		return
	
	score += 1

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE && !paused:
			pause_game("esc")
		if event.pressed and event.keycode == KEY_M && !paused:
			#m for mute ... unused really
			pause_game("m")
		


func pause_game(reason):
	if paused:
		return
	#print("PAUSING")
	#print("Transition frame before pause: ", $Transition/AnimationPlayer/WipeAnimation.frame)
	#print("Transition animation: ", $Transition/AnimationPlayer/WipeAnimation.animation)
	paused = true
	
	pause_menu = pause_menu_scene.instantiate()
	add_child(pause_menu)
	
	get_tree().paused = true
	CursorManager.set_paused(true)
	#print("Transition frame after pause: ", $Transition/AnimationPlayer/WipeAnimation.frame)


func resume_game():
	if !paused:
		return
	
	paused = false
	get_tree().paused = false
	CursorManager.set_paused(false)
	
	if pause_menu:
		pause_menu.queue_free()
		pause_menu = null

func return_from_submenu():
	for menu in get_children():
		if menu.name == "SettingsMenu":
			menu.queue_free()
			
	if pause_menu:
		pause_menu.process_mode = Node.PROCESS_MODE_WHEN_PAUSED
		pause_menu.visible = true
