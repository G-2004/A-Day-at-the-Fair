extends Node2D

signal screen_covered
signal transition_finished
signal transition_ending
signal prepare_game

var cancelled := false
var life = preload("res://Scenes/Assets/life.tscn")
var digit = preload("res://Scenes/Assets/digit.tscn")
var instructions = preload("res://Scenes/Assets/instruction_icons.tscn")
@onready var life_points = $LifeLocator.get_children()
@onready var score_points = $ScoreLocator.get_children()
var digit_textures = [
	preload("res://Traditional_Assets/images/numbers/0.png"),
	preload("res://Traditional_Assets/images/numbers/1.png"),
	preload("res://Traditional_Assets/images/numbers/2.png"),
	preload("res://Traditional_Assets/images/numbers/3.png"),
	preload("res://Traditional_Assets/images/numbers/4.png"),
	preload("res://Traditional_Assets/images/numbers/5.png"),
	preload("res://Traditional_Assets/images/numbers/6.png"),
	preload("res://Traditional_Assets/images/numbers/7.png"),
	preload("res://Traditional_Assets/images/numbers/8.png"),
	preload("res://Traditional_Assets/images/numbers/9.png")
]
var keyboard_icon = preload("res://Traditional_Assets/images/keyboard.png")
var spacebar_icon = preload("res://Traditional_Assets/images/spacebar.png")
var mouse_icon = preload("res://Traditional_Assets/images/mouse.png")
var info_textures = [
	preload("res://Traditional_Assets/images/keyboard.png"),
	preload("res://Traditional_Assets/images/spacebar.png"),
	preload("res://Traditional_Assets/images/mouse.png")
]

var start_x = 160
var spacing = 14
var controls := []
var instruction_text := ""

func _ready():
	$AnimationPlayer/WipeAnimation.visible = false
	$AnimationPlayer/WipeAnimation.z_index = 100
	
func set_controls(active_controls, instruction_text_input):
	controls = active_controls
	instruction_text = instruction_text_input

func transition(lives, score):
	cancelled = false
	$AnimationPlayer/WipeAnimation.visible = true
	await $AnimationPlayer.cover_screen()
	if cancelled:
		return
	
	#Display Lives
	screen_covered.emit()
	CursorManager.set_cursor("pointer")
	prepare_game.emit()
	for i in lives:
		var life_icon = life.instantiate()
		life_icon.position = life_points[i].position
		$LifeHolder.add_child(life_icon)
		life_icon.z_index = 109
		
	#Display Score
	# turn numbers into an array of numbers for each digit place
	var score_string = str(score)
	var width = (score_string.length() -1) * spacing
	start_x = 160 - width / 2
	for i in score_string.length():
		var curr_digit = int(score_string[i])#turn into single digit
		var digit_icon = digit.instantiate()
		digit_icon.get_node("Sprite2D").texture = digit_textures[curr_digit]
		digit_icon.position.x = start_x + i * spacing
		digit_icon.position.y = score_points[0].position.y
		$ScoreHolder.add_child(digit_icon)
		digit_icon.z_index = 110
	await $AnimationPlayer.hold_screen() #play the hold animation and don't move on til it's over
	if cancelled:
		return
	
	#Display control Icon
	for i in controls.size():
		var curr = controls[i] #turn into single digit
		var instruction_icon = instructions.instantiate()
		instruction_icon.get_node("Sprite2D").texture = info_textures[curr]
		instruction_icon.position.x = start_x + i * spacing
		instruction_icon.position.y = score_points[0].position.y + 80 #CHANGE
		$InfoHolder.add_child(instruction_icon)
		instruction_icon.z_index = 110
		
	#Display instruction text
	$InstructionLabel.visible = true
	$InstructionLabel.text = instruction_text

	#upon end of hold screen emit signal that starts microgame
	await $AnimationPlayer.hold_screen()
	if cancelled:
		return
	transition_ending.emit() 
	
	#reveal the microgame after reveal is over hide transition animation and instructional text
	await $AnimationPlayer.reveal_screen()
	if cancelled:
		return
	transition_finished.emit() # a usless signal
	$AnimationPlayer/WipeAnimation.visible = false
	$InstructionLabel.visible = false
	
	#Clear score lives and instruction icon from screen
	for child in $InfoHolder.get_children():
		child.queue_free()
		
	for child in $LifeHolder.get_children():
		child.queue_free()

	for child in $ScoreHolder.get_children():
		child.queue_free()
