extends Node
signal animate_cursor(cursor_type: int)
signal click

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_intereactable_interact(type: int) -> void:
	animate_cursor.emit(type)
	
func mouse_clicked() -> void:
	click.emit()
