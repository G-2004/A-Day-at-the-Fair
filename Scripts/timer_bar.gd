extends Node2D #TimerBar

@onready var timer = $"../Timer" #logic (sibling)
@onready var ticket_timer = $TicketTimer #animation (child)
@onready var saved_frame = 10

func _ready():
	timer.time_changed.connect(calculate_frame)

func calculate_frame(time_left):
	var remaining_percent = time_left / timer.time_limit # percent/decimal form of time remaining
	var drained_percent = 1 - remaining_percent #invert to work correctly. 0-10 not 10-0
	var frame = ceil(drained_percent * 9) # animation contains frames 0 - 10 totaling 11 (update to auto find # of frames maybe?)
	if drained_percent >= 0.98: # only use empty frame when very very close to game ending , lil leeway so you can feel you saved it just in time
		ticket_timer.frame = 10
		return
	ticket_timer.frame = frame
	check_frame_change(frame)

func check_frame_change(frame):
	if saved_frame == frame:
		return
	elif frame != 10:
		AudioManager.play_paper_rip()
		saved_frame = frame
