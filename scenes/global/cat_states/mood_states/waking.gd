extends CatState

@export_range(0.5, 10.0, 0.01) var wake_wait_time:float = 3.0
var wake_timer:Timer = null

#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	wake_timer = Timer.new()
	wake_timer.name = "WakeTimer"
	wake_timer.wait_time = wake_wait_time
	wake_timer.one_shot = true
	add_child(wake_timer)
	wake_timer.timeout.connect(_on_wake_timer_timeout)

func _enter() -> void:
	cat.current_expression = &"weary"
	wake_timer.start()

func _exit() -> void:
	wake_timer.stop()

#-----------------------------------------
# Local Functions
#-----------------------------------------


#-----------------------------------------
# Signal Functions
#-----------------------------------------
func _on_wake_timer_timeout() -> void:
	match health_state_name:
		&"VerySick":
			request_state_change.emit(&"Hot")
		&"Sick":
			request_state_change.emit(&"Cold")
		&"Healthy":
			request_state_change.emit(&"Hungry")
