extends Area2D


@onready var coin_manager = get_parent()
var value := 0
var sprite
var hb_size := 1
var dragging := false
var mouse_pos 
var drag_offset

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				if coin_manager.dragged_coin != null:
					return
				if coin_manager.get_top_coin() != self:
					return
				AudioManager.play_coin_pickup()
				mouse_pos = get_global_mouse_position()
				dragging = event.pressed
				drag_offset = global_position - get_global_mouse_position()
				coin_manager.dragged_coin = self
			else:
				dragging = false
				coin_manager.dragged_coin = null
				AudioManager.play_coin_pickup()
			
func _process(delta):
	if dragging:
		global_position = get_global_mouse_position() + drag_offset
