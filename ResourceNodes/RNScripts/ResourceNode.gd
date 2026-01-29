extends Area2D

@warning_ignore("unused_signal")
signal resource_clicked(position: Vector2, name: Area2D)

#sends signal when clicked
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		emit_signal("resource_clicked", global_position, self)
