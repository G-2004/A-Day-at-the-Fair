extends Control

var cancelled := false
var life = preload("res://Scenes/Assets/life.tscn")
var digit = preload("res://Scenes/Assets/digit.tscn")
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

var start_x = 160
var spacing = 14

func _ready() -> void:
	AudioManager.stop_all_sfx()

func display_score(score):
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
		digit_icon.z_index = 951
