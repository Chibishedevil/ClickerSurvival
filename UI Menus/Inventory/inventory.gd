extends Control
#Script for Inventory

# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Update Art for Button & Panels
#  ⊹ Make resource go into inventory slot when gathered
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

@onready var inventory_panel : TextureRect = $TextureRect


func _ready() -> void:
	self.visible = false
	inventory_panel.visible = false


func _process(_delta: float) -> void:
	pass


#Toggle Inventory open/close
func _on_button_pressed() -> void:
	inventory_panel.visible = !inventory_panel.visible


#Make Inventory Button visible after collecting a resource
func _on_camper_resource_gathered() -> void:
	if self.visible == false:
		self.visible = true
