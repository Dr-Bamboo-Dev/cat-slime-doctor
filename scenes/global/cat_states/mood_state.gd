@icon("uid://dcpuj4vosjkfn")
extends Node
class_name State

@warning_ignore("unused_signal")
signal request_state_change(new_state)

#-----------------------------------------
# Inherited Functions
#-----------------------------------------


#-----------------------------------------
# Local Functions
#-----------------------------------------
func _enter() -> void:
	pass

func _exit() -> void:
	pass

@warning_ignore("unused_parameter")
func _update(delta:float) -> void:
	pass

@warning_ignore("unused_parameter")
func _physics_update(delta:float) -> void:
	pass

@warning_ignore("unused_parameter")
func _notify(notice:StringName) -> void:
	pass

#-----------------------------------------
# Signal Functions
#-----------------------------------------
