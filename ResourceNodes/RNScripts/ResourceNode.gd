@tool
extends Area2D
# Script for Default Resource Node / Spawner

# NOTE: For more info on how this node is arranged: 
# https://www.youtube.com/watch?v=tzr-81qnS5g&list=PL8VGDn5bxwDa8sAB-bz_l6aJbT_SnHrID&index=4
# The spawner is the "item" in this case, since it will continually spawn gatherable resources
# More: https://www.youtube.com/watch?v=rlyJDfAx2p8&list=PL8VGDn5bxwDa8sAB-bz_l6aJbT_SnHrID&index=5

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

@warning_ignore("unused_signal")
signal resource_clicked(position: Vector2, name: Area2D)

@export var resource_type = ""
@export var resource_name = ""
@export var resource_description = ""

@export var resource_sprite : Texture2D
@export var resource_icon : Texture2D

@export var resource_quantity : int

@onready var spawner_sprite : Sprite2D = $Sprite2D

var scene_path : String = "res://ResourceNodes/ResourceNode.tscn"



# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎


func _ready():
	if not Engine.is_editor_hint():
		spawner_sprite.texture = resource_sprite


func _process(_delta: float) -> void:
#   Allows changes to be made while game is running
	if Engine.is_editor_hint():
		spawner_sprite.texture = resource_sprite


#sends signal when clicked
func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed:
		emit_signal("resource_clicked", global_position, self)


# Adds resource to global resource dictionary
func gather_resource():
#   All resource properties changeable in Inspector Window
	var item = {
		"quantity" : resource_quantity,
		"type" : resource_type,
		"name" : resource_name,
		"description" : resource_description,
		"icon" : resource_icon,
		"scene_path" : scene_path,
	}
	if Globals.player_node:
		Globals.add_resource(item)


func _on_camper_resource_gathered() -> void:
	gather_resource()
