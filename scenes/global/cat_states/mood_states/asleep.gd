extends CatState


#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _enter() -> void:
	cat.current_expression = &"asleep_zen"

func _notify(notice:StringName) -> void:
	match notice:
		&"day_start": wake_up()

#-----------------------------------------
# Local Functions
#-----------------------------------------
func wake_up() -> void:
	request_state_change.emit(&"Waking")

#-----------------------------------------
# Signal Functions
#-----------------------------------------
