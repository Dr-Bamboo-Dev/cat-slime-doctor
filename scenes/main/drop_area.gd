@icon("res://assets/textures/Icons/archive_arrow_down.svg")
class_name DropArea extends Area3D

@export var marker: Marker3D
@export var current_item: Node3D = null
@export var accepted_items: Array[StringName] = []

func drop_item(item: Node3D) -> bool:
	if current_item:
		return false
	if accepted_items.size() > 0:
		if not item.name in accepted_items:
			print("Item not accepted")
			return false
	current_item = item
	current_item.reparent(marker)
	current_item.rotation = Vector3.ZERO
	current_item.position = Vector3.ZERO
	return true
