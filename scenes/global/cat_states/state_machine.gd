@icon("res://assets/textures/Icons/head_with_gear.svg")
extends Node
class_name StateMachine

@export var initial_state:State = null
var current_state:State = null
var states:Dictionary[StringName,State] = {}

#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	for child:Node in get_children():
		if child is State: states[child.name] = child
	if initial_state == null: push_error("No initial state set!"); return
	current_state = initial_state
	current_state._enter()

func _process(delta: float) -> void:
	current_state._update(delta)

func _physics_process(delta: float) -> void:
	current_state._physics_update(delta)

#-----------------------------------------
# Local Functions
#-----------------------------------------
@warning_ignore("unused_parameter")
func _change_current_state(new_state_name:StringName) -> void:
	if new_state_name != current_state.name:
		current_state = states[new_state_name]

func notify_current_state(notice:StringName) -> void:
	current_state._notify(notice)

#-----------------------------------------
# Signal Functions
#-----------------------------------------
