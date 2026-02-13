extends Node2D
# Script for Tools

# NOTE: This node is arranged similarly to the ResourceNode
# An aside: I was watching this tutorial and it may contain some info about how
#           to make sure weapon use occurs only after a minimum duration, which
#           might be necessary to implement later in relation to tool animations...
#                              Bookmarking it here:
#                    https://www.youtube.com/watch?v=OT7pqInFY6M

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

@export var item_type = ""
@export var tool_name = ""
@export var tool_description = ""

@export var tool_sprite : Texture2D
@export var tool_icon : Texture2D

@export var tool_yeild : int
@export var tool_speed : int

@onready var sprite : Sprite2D = $Sprite2D
@onready var info_panel: PanelContainer = $PanelContainer

var scene_path : String = "res://Tools/tool.tscn"


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

func _ready() -> void:
	info_panel.visible = false
	if not Engine.is_editor_hint():
		sprite.texture = tool_sprite


func _process(_delta: float) -> void:
#   Allows changes to be made while game is running
	if Engine.is_editor_hint():
		sprite.texture = tool_sprite



# Adds tool to global player inventory
func add_to_inventory():
#   All properties changeable in Inspector Window
	var item = {
		"yeild" : tool_yeild,
		"speed" : tool_speed,
		"type" : item_type,
		"name" : tool_name,
		"description" : tool_description,
		"icon" : tool_icon,
		"scene_path" : scene_path,
	}
	if Globals.player_node:
		Globals.add_item(item)


# Temporary: Press the up arrow key to add the pick axe to inventory
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_up"):
		add_to_inventory()
	if event is InputEventMouseMotion:
		info_panel.visible = sprite.is_pixel_opaque(get_local_mouse_position())
