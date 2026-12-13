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
	for state:State in states.values():
		state.request_state_change.connect(_on_request_state_change)
	
	if initial_state == null: push_error("No initial state set!"); return
	get_tree().root.ready.connect(_on_tree_ready, CONNECT_ONE_SHOT)

func _process(delta: float) -> void:
	current_state._update(delta)

func _physics_process(delta: float) -> void:
	current_state._physics_update(delta)

#-----------------------------------------
# Local Functions
#-----------------------------------------
func _change_current_state(new_state_name:StringName) -> void:
	if new_state_name != current_state.name:
		current_state._exit()
		current_state = states[new_state_name]
		current_state._enter()

func notify_current_state(notice:StringName) -> void:
	current_state._notify(notice)

#-----------------------------------------
# Signal Functions
#-----------------------------------------
func _on_tree_ready() -> void:
	current_state = initial_state
	current_state._enter()

func _on_request_state_change(new_state_name:StringName) -> void:
	_change_current_state(new_state_name)
