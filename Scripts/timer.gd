extends Node #Timer

signal time_changed(time_left)
signal timer_finished

@onready var timer_bar = $TimerBar

var time_limit: float = 10.0
var time_left: float = 0.0
var running := false

#start timer for x seconds
func start(duration: float):
	time_limit = duration
	time_left = duration
	running = true
	time_changed.emit(time_left)

#pause that timer
func stop():
	running = false

#reset time left to the set maximum
func reset():
	time_left = time_limit
	time_changed.emit(time_left)

#lower the time remaining by time since last frame each frame
func _process(delta): #delta is the amount of time (in seconds) since the previous frame
	if !running:
		return
		
	if time_left <= 0:
		time_left = 0
		running = false
		time_changed.emit(time_left)
		timer_finished.emit()
	else:
		time_left -= delta
		time_changed.emit(time_left)
	
