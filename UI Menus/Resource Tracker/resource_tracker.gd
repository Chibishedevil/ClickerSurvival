extends Control
#Script for Resource Tracker Node

# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Update Art for Panel & Resource Icons
#  ⊹ Visibility troubles, figure out how to solve
#  ⊹ For some reason the information about the resource is not being passed on
#    ex: name, description
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

@onready var details_panel : PanelContainer = $"Details Panel"
@onready var resource_count : Label = $"Resource Panel/Resource Count"
@onready var resource_icon : TextureRect = $"Resource Panel/Resource Icon"
@onready var name_label : Label = $"Details Panel/MarginContainer/Name"
@onready var description_label: Label = $"Details Panel/MarginContainer/Description"
var count : int = 0
var item = null

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎



func _ready() -> void:
	#self.visible = false
	details_panel.visible = false
	Globals.resources_updated.connect(_on_resources_updated)



func _on_resources_updated() -> void:  
	pass


# Default Empty Resource Panel
func set_empty():
	resource_icon.texture = null
	resource_count.text = ""


# Set Resource Panel Item with its value from dictionary
func set_item(new_item):
	item = new_item
	resource_icon.texture = new_item["icon"]
	resource_count.text = str(item["quantity"])
	name_label.text = new_item["name"]
	description_label.text = new_item["description"]


func _on_panel_mouse_entered() -> void:
	details_panel.visible = true

func _on_panel_mouse_exited() -> void:
	details_panel.visible = false
