extends CharacterBody2D
#Player Script

# NOTE: For more info on apply_equipment_effect function:
#       https://www.youtube.com/watch?v=KibibQBhwBM&list=PL8VGDn5bxwDa8sAB-bz_l6aJbT_SnHrID&index=10

# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Update Art for Panel & Resource Icons
#  ⊹ Make appy_equipment_effect function more modular for use with other tools
#    that have different effects
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎


@warning_ignore("unused_signal")
signal resource_gathered

@export var move_speed: float = 80.0
var target_position: Vector2 = Vector2.ZERO
var has_target: bool = false

var target_object : Area2D


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

func _ready():
	Globals.set_player_reference(self)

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
			emit_signal("resource_gathered")
	else:
		velocity = Vector2.ZERO


@warning_ignore("shadowed_variable_base_class")
func _on_resource_node_resource_clicked(position, name):
	target_position = position
	has_target = true
	target_object = name


func apply_equipment_effect(item):
	if target_object != null:
		target_object.resource_quantity += item["yeild"]
