extends Node2D
class_name Horse

var is_finished := false
var move_speeds = [8.0, 9.0, 10.0]
var jump_heights_array = [3.0, 6.0, 8.0]
var jump_height = 3.0
var is_moving := false

var self_move_progress := 0.0
var self_move_duration := 0.15
var self_move_start_x := 0.0
var self_move_start_y := 0.0
var self_move_distance := 0.0
