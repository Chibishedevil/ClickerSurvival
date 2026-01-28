extends Area2D

signal resource_clicked(position: Vector2)

#sends signal when clicked
func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		emit_signal("resource_clicked", global_position)
