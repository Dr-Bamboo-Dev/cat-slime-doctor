extends RayCast3D

func _process(_delta: float) -> void:
	var collider: Node3D = get_collider()
	if collider:
		var collider_parent: Node3D = collider.get_parent()
		if "PantryDoor" in collider_parent.name:
			_handle_door(collider, deg_to_rad(100.0))
		elif "FridgeDoor" in collider_parent.name:
			_handle_door(collider, deg_to_rad(-100.0))
		elif "CupboardDoor" in collider_parent.name:
			if "Left" in collider_parent.name:
				_handle_door(collider, deg_to_rad(-100.0))
			else:
				_handle_door(collider, deg_to_rad(100.0))
		elif "MicrowaveDoor" in collider_parent.name:
			_handle_door(collider, deg_to_rad(-136.0))
		elif "SinkFaucetKnob" in collider_parent.name:
			if "SinkFaucetKnobLeft" in collider_parent.name:
				_handle_sink(collider, deg_to_rad(70.0))
			else:
				_handle_sink(collider, deg_to_rad(-70.0))


func _handle_sink(knob: Node3D, max_rotation: float) -> void:
	if Input.is_action_just_pressed("interact"):
		var knob_mesh: MeshInstance3D = knob.get_parent() as MeshInstance3D
		var knob_body: StaticBody3D = knob as StaticBody3D
		knob_body.set_collision_layer_value(1, false)
		var tween: Tween = get_tree().create_tween()
		var target_rotation: float = 0.0 if knob_mesh.rotation.y != 0.0 else max_rotation
		tween.tween_property(knob_mesh, "rotation:y", target_rotation, 0.4)

		await tween.finished
		knob_body.set_collision_layer_value(1, true)
	

func _handle_door(door: Node3D, max_rotation: float) -> void:
	if Input.is_action_just_pressed("interact"):
		var door_mesh: MeshInstance3D = door.get_parent() as MeshInstance3D
		var door_body: StaticBody3D = door as StaticBody3D
		door_body.set_collision_layer_value(1, false)
		var tween: Tween = get_tree().create_tween()
		var target_rotation: float = deg_to_rad(0.0)
		if door_mesh.rotation.y == deg_to_rad(0.0):
			target_rotation = max_rotation
		tween.tween_property(door_mesh, "rotation:y", target_rotation, 0.4)
	
		await tween.finished
		door_body.set_collision_layer_value(1, true)
		
