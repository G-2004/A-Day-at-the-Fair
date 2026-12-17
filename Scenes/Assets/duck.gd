extends Area2D

signal duck_shot

@export var wave_width := 49.0
@export var wave_height := 11.0 #not wave height more like duck bob height
@export var speed := 30.0
@export var inverted_movement := false;

var start_position: Vector2

func _ready():
	start_position = position

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			duck_shot.emit()
			AudioManager.play_duck_quack_01()
			queue_free()

func _process(delta):
	if inverted_movement:
		position.x -= speed * delta
	else:
		position.x += speed * delta

	var progress = (position.x - start_position.x) / (wave_width/2)
	position.y = start_position.y - sin(progress * PI) * wave_height
