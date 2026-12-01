class_name Player extends CharacterBody3D

const SPEED: float = 10.4
const ACCELERATION: float = 20.0

@export var camera_controller: CameraController


func _physics_process(delta: float) -> void:
	_handle_movement(delta)
	_handle_raycast()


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
	
	target_velocity.y = velocity.y
	velocity = target_velocity
	move_and_slide()


func _handle_raycast() -> void:
	var raycast: RayCast3D = camera_controller.raycast
	var collider: Node3D = raycast.get_collider()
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
