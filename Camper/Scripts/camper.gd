extends CharacterBody2D

@export var move_speed: float = 80.0
var target_position: Vector2 = Vector2.ZERO
var has_target: bool = false

#travels to resource node when clicked
func _physics_process(_delta):
	if has_target:
		var direction = target_position - global_position
		if direction.length() > 4.0:
			velocity = direction.normalized() * move_speed
			move_and_slide()
		else:
			velocity = Vector2.ZERO
			has_target = false
	else:
		velocity = Vector2.ZERO

func _on_resource_node_resource_clicked(position):
	target_position = position
	has_target = true
