extends Node2D

signal microgame_finished(success)

@export var time_limit := 10.0
var digit = preload("res://Scenes/Assets/digit.tscn")
@onready var digit_points = $ValueLocator.get_children() #Could be renamed to something more apt
@onready var coin_spawns = $CoinSpawnPoints.get_children()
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
var coin_scene = preload("res://Scenes/Assets/coin.tscn")
var controls = [2]
var instruction_text = "PAY"
var coin_values = [1, 5, 10, 25]
var total_coins := 0
var needed_value := 0
var finished := false

func _ready() -> void:
	CursorManager.set_cursor("pointer")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	total_coins = randi_range(1, 4)
	for i in range(total_coins):
		var coin = coin_scene.instantiate()
		var coin_slot = randi_range(0, coin_spawns.size() - 1)
		var coin_point = coin_spawns.pop_at(coin_slot)
		coin.position = coin_point.position
		coin.z_index = i + 10
		$CoinManager.add_child(coin)
		var selected_value_slot = randi_range(0, coin_values.size() -1)
		var selected_value = coin_values[selected_value_slot]
		coin.value = selected_value
		var add_me_q = randi_range(0, 1)
		if add_me_q == 1 || i == 0:
			needed_value += coin.value
		var collision_shape = coin.get_node("CollisionShape2D")
		collision_shape.shape = collision_shape.shape.duplicate()
		
		#Based on the coins value give it the appropriate sprite and hitbox
		match coin.value:
			1:
				coin.get_node("Sprite2D").texture = preload("res://Traditional_Assets/images/coins/1.png")
				collision_shape.shape.radius = 12.5
			5:
				coin.get_node("Sprite2D").texture = preload("res://Traditional_Assets/images/coins/5.png")
				collision_shape.shape.radius = 16.5
			10:
				coin.get_node("Sprite2D").texture = preload("res://Traditional_Assets/images/coins/10.png")
				collision_shape.shape.radius = 10.5
			25:
				coin.get_node("Sprite2D").texture = preload("res://Traditional_Assets/images/coins/25.png")
				collision_shape.shape.radius = 18.5
	#Display Value Needed to win
	var value_string = str(needed_value)
	var width = value_string.length() * spacing
	start_x = 160 - width / 2
	for i in value_string.length():
		var curr_digit = int(value_string[i])#turn into single digit
		var digit_icon = digit.instantiate()
		digit_icon.get_node("Sprite2D").texture = digit_textures[curr_digit]
		digit_icon.position.x = start_x + i * spacing
		digit_icon.position.y = digit_points[0].position.y
		$ValueHolder.add_child(digit_icon)
		digit_icon.z_index = 110
		
func _process(delta: float) -> void:
	if needed_value == $Hand.value_total && !finished:
		finished = true
		microgame_finished.emit(true)
		print("win")
		

func game_over():
	finished = true
	microgame_finished.emit(false)
	
func victory_animation(success):
	var sprite = Sprite2D.new()
	sprite.texture = preload("res://Traditional_Assets/images/cutscenes/new_stuffie.png")
	sprite.position = Vector2(160, 90)
	add_child(sprite)
