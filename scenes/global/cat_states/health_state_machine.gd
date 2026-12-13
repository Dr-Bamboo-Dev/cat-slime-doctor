extends StateMachine


#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	super._ready()
	CatState.health_state_name = initial_state.name

func _change_current_state(new_state_name:StringName) -> void:
	super._change_current_state(new_state_name)
	CatState.health_state_name = new_state_name

#-----------------------------------------
# Local Functions
#-----------------------------------------


#-----------------------------------------
# Signal Functions
#-----------------------------------------
