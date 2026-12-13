extends Node

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		get_tree().quit()
	elif event.is_action_pressed("free_mouse"):
		free_mouse()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		capture_mouse()


func free_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func capture_mouse() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
