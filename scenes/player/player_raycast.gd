extends RayCast3D

func _process(_delta: float) -> void:
	var collider: Node3D = get_collider()
	if collider:
		if "Door" in collider.get_parent().name:
			_handle_door(collider.get_parent())


func _handle_door(door: Node3D) -> void:
	if Input.is_action_just_pressed("interact"):
		var tween: Tween = get_tree().create_tween()
		var target_rotation: float = deg_to_rad(0.0)
		if door.rotation.y == deg_to_rad(0.0):
			target_rotation = deg_to_rad(100.0)
		tween.tween_property(door, "rotation:y", target_rotation, 0.1)
