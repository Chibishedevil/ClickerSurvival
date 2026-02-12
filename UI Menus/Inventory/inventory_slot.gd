extends Panel
# Default Script for Inventory Slots


# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Consider adding a quantity label to keep track of # of resources in the inventory
#  ⊹ Consider adding an info panel
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎


@onready var button : Button = $Button


# Slot Item
var item = null

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

# Default Empty Slot
func set_empty():
	button.icon = null

# Set slot item with its value from dictionary
func set_item(new_item):
	item = new_item
	button.icon = new_item["icon"] # make sure this matches the dictionary


# May use this in the future to allow specific usage of items
func _on_button_pressed() -> void:
	pass 

# May use these in the future to bring up an info window on mouse hover
func _on_button_mouse_entered() -> void:
	pass # Replace with function body.
func _on_button_mouse_exited() -> void:
	pass # Replace with function body.
