extends Node
#Autoload script for Global Variables


# NOTE: To reference variables from this script in other scripts: 
# type Globals.example_variable
# ...
# You can access variables declared in this script from any other script
# ...
# Tutorial / More Info: https://youtu.be/wLWs6KTsLIE?si=uudYNEW9iqW59W0i


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
# Variables Sector: Declare Here


signal resources_updated
signal inventory_updated

@onready var resource_tracker_scene = preload("res://UI Menus/Resource Tracker/resource_tracker.tscn")
@onready var inventory_slot_scene = preload("res://UI Menus/Inventory/slot.tscn")

# Resource Items Array
var resources = []

# Inventory Items Array
var inventory = []

# Player
var player_node : Node = null

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎


func _ready():
	inventory.resize(6)
	resources.resize(1)


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
# Resource Sector

# Adds item to resource tracker; returns TRUE if successful
func add_resource(item):
	for i in range(resources.size()):
		if resources[0] != null and resources[0]["type"] == item["type"]:
			resources[0]["quantity"] += item["quantity"]
			resources_updated.emit()
			return true
		elif resources[0] == null:
			resources[0] = item
			resources_updated.emit()
			return true
		return false

# Removes resource from total
func spend_resource():
	resources_updated.emit()


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
# Inventory Sector


# Adds item to inventory; returns TRUE if successful
func add_item(item):
	for i in range(inventory.size()):
		if inventory[0] != null and inventory[0]["type"] == item["type"]:
			inventory[0]["quantity"] += item["quantity"]
			inventory_updated.emit()
			return true
		elif inventory[0] == null:
			inventory[0] = item
			inventory_updated.emit()
			return true
		return false


# Removes item from inventory
func remove_item():
	inventory_updated.emit()

# For increasing inventory size (?)
func increase_inventory_size():
	inventory_updated.emit()


# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
# Player Sector

func set_player_reference(player):
	player_node = player

# ≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎≎
