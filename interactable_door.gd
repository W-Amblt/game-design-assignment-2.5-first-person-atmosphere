extends Area2D
signal interact(type: interactive_types)
signal mouse_clicked

enum interactive_types {CLICKABLE, LOCKED, IDLE}
@export var interact_type = interactive_types.CLICKABLE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mouse_entered() -> void:
	interact.emit(interact_type)


func _on_mouse_exited() -> void:
	interact.emit(-1)
