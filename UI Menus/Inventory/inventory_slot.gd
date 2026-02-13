extends Panel
# Default Script for Inventory Slots


# To Do:
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
#  ⊹ Consider adding a quantity label to keep track of # of items in the inventory
#  ⊹ Consider adding a panel that pops up to give multiple use options
# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎


@onready var button : Button = $Button
@onready var info_panel : PanelContainer = $PanelContainer
@onready var name_label : Label = $PanelContainer/Name
@onready var description_label : Label = $PanelContainer/Description


# Slot Item
var item = null

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎

func _ready():
	info_panel.visible = false

# Default Empty Slot
func set_empty():
	button.icon = null

# Set slot item with its value from dictionary
func set_item(new_item):
	item = new_item
	button.icon = new_item["icon"]
	name_label.text = new_item["name"]
	description_label.text = new_item["description"]


# Equips items
func _on_button_pressed() -> void:
	if item != null:
		if Globals.player_node:
			Globals.player_node.apply_equipment_effect(item)


# May use these in the future to bring up an info window on mouse hover
func _on_button_mouse_entered() -> void:
	info_panel.visible = true
func _on_button_mouse_exited() -> void:
	info_panel.visible = false
