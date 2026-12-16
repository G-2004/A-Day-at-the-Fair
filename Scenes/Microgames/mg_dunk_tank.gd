extends Node2D
#@onready var timer = $Timer

@export var time_limit := 10.0
var finished := false
var controls = [2]
var instruction_text = "Hit"
signal microgame_finished(success)

func _ready():
	CursorManager.set_cursor("crosshair")
	
	var manager_scene = get_tree().current_scene
	var speed = manager_scene.speed
	time_limit = time_limit / speed
	
	$ObjectManager/Target.target_hit.connect(_on_target_hit)
	#timer.start(10.0)
	#timer.timer_finished.connect(game_over)
	
func game_over():
	finished = true
	microgame_finished.emit(false)
	#print("Time's up!")
	
func _on_target_hit() -> void:
	if finished == false:
		print("win")
		finished = true
		microgame_finished.emit(true)
