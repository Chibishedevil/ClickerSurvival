extends Control
#Script for Inventory

# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Update Art for Button & Panels
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

@onready var inventory_panel : TextureRect = $TextureRect
@onready var grid_container : GridContainer = $TextureRect/GridContainer


func _ready() -> void:
	self.visible = false
	inventory_panel.visible = false
	Globals.inventory_updated.connect(on_inventory_updated)
	on_inventory_updated()


func _process(_delta: float) -> void:
	pass


#Toggle Inventory open/close
func _on_button_pressed() -> void:
	inventory_panel.visible = !inventory_panel.visible


#Make Inventory Button visible after collecting a resource
func _on_camper_resource_gathered() -> void:
	if self.visible == false:
		self.visible = true

func on_inventory_updated():
	_clear_grid_container()
	for item in Globals.inventory:
		var slot = Globals.inventory_slot_scene.instantiate()
		grid_container.add_child(slot)
		if item != null:
			slot.set_item(item)
		else:
			slot.set_empty()

# Clears all Inventory Slots
func _clear_grid_container():
	while grid_container.get_child_count() > 0:
		var child = grid_container.get_child(0)
		grid_container.remove_child(child)
		child.queue_free()
