extends Area2D

signal target_hit
@onready var game_scene = get_parent().get_parent()
@onready var manager = get_parent()
var thrown = false

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var object_hit = manager.get_top_asset()
			if thrown == false:
				if object_hit == self:
					target_hit.emit()
				thrown = true
