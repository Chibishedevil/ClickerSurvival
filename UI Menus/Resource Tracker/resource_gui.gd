extends Control
# Script for Resource GUI

@onready var vbox : VBoxContainer = $VBoxContainer


func _ready() -> void:
	self.visible = false
	Globals.resources_updated.connect(on_resources_updated)
	on_resources_updated()

func on_resources_updated():
	_clear_vbox()
	for item in Globals.resources:
		var panel = Globals.resource_tracker_scene.instantiate()
		vbox.add_child(panel)
		if item != null:
			panel.set_item(item)
		else:
			panel.set_empty()

func _clear_vbox():
	while vbox.get_child_count() > 0:
		var child = vbox.get_child(0)
		vbox.remove_child(child)
		child.queue_free()


func _on_camper_resource_gathered() -> void:
	if self.visible == false:
		self.visible = true
