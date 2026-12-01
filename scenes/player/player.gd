class_name Player extends CharacterBody3D

const SPEED: float = 10.4
const ACCELERATION: float = 20.0


func _physics_process(delta: float) -> void:
	_handle_movement(delta)


func _handle_movement(delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector(
		&"move_left", &"move_right", &"move_forward", &"move_back"
	)
	var move_direction: Vector3 = (
		transform.basis * Vector3(input_direction.x, 0.0, input_direction.y)
	).normalized()
	
	
	var target_velocity: Vector3 = lerp(
		velocity, 
		move_direction * SPEED, 
		delta * ACCELERATION
	)
	
	print(target_velocity)
	target_velocity.y = velocity.y
	velocity = target_velocity
	move_and_slide()
