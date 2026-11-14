extends AnimatedSprite2D
var can_click = false
var Ttype = 0
signal clicked

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	global_position = get_global_mouse_position()
	mouseClick()
	

func change_cursor(type: int):
	Ttype = type
	if type == 0:
		self.play("clickable")
		can_click = true
	elif type == 1:
		self.play("locked")
		self.offset = Vector2(-3, -5)
		can_click = true
	elif type <= 0:
		self.play("default")
		
func mouseClick() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_click and Ttype != 1:
		can_click = false
		get_tree().change_scene_to_file("res://room_2.tscn")
