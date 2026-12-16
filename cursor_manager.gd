extends CanvasLayer

@onready var pointer_cursor = preload("res://Traditional_Assets/images/cursor.png")
@onready var crosshair_cursor = preload("res://Traditional_Assets/images/crosshair.png")

@onready var active_cursor: String = "default"
@onready var paused := false

@onready var cursor_sprite: Sprite2D

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 100

	cursor_sprite = Sprite2D.new()
	add_child(cursor_sprite)

	cursor_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN

	update_cursor()

func _process(_delta):
	var mouse_position = get_viewport().get_mouse_position()
	
	if active_cursor == "crosshair" and !paused:
		cursor_sprite.position = mouse_position
	else:
		cursor_sprite.position = mouse_position + Vector2(-1, -1)

func set_cursor(cursor_name: String):
	active_cursor = cursor_name
	update_cursor()

func set_paused(state: bool):
	paused = state
	update_cursor()

func update_cursor():
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	if paused:
		cursor_sprite.texture = pointer_cursor
		cursor_sprite.centered = false
	elif active_cursor == "crosshair":
		cursor_sprite.texture = crosshair_cursor
		cursor_sprite.centered = true
	elif active_cursor == "pointer":
		cursor_sprite.texture = pointer_cursor
		cursor_sprite.centered = false
	else:
		cursor_sprite.texture = pointer_cursor
		cursor_sprite.centered = false
