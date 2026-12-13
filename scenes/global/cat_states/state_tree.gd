@icon("res://assets/textures/Icons/subdivision.svg")
extends Node
class_name StateTree

var state_machines:Array[StateMachine] = []
var state_trees:Array[StateTree] = []

#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	var children = get_children()
	for child in children:
		if child is StateMachine:
			state_machines.append(child)
		elif child is StateTree:
			state_trees.append(child)
	
	CatState.cat = get_tree().current_scene.get_node_or_null("Cat")
	if CatState.cat == null: push_error("Cat not found!")

#-----------------------------------------
# Local Functions
#-----------------------------------------
func notify_state_tree(notice:StringName) -> void:
	for machine in state_machines:
		machine.notify_current_state(notice)
	for tree in state_trees:
		tree.notify_state_tree(notice)

#-----------------------------------------
# Signal Functions
#-----------------------------------------
