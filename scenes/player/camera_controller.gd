class_name CameraController extends Node3D
@export var player: Player

@export_subgroup("Internal Nodes")
@export var camera: Camera3D
@export var raycast: RayCast3D

const SENSITIVITY: float = 0.005

var tilt_amount: float = 0.0
var pan_amount: float = 0.0
var target_rotation: Vector2 = Vector2.ZERO


func _unhandled_input(event: InputEvent) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		return

	if event is InputEventMouseMotion:
		tilt_amount += -(event as InputEventMouseMotion).screen_relative.y * SENSITIVITY
		pan_amount += -(event as InputEventMouseMotion).screen_relative.x * SENSITIVITY


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	target_rotation.y = player.global_rotation.y


func _process(_delta: float) -> void:
	target_rotation.x = clampf(target_rotation.x + tilt_amount, deg_to_rad(-80), deg_to_rad(85))
	target_rotation.y += pan_amount
	
	transform.basis = Basis.from_euler(Vector3(target_rotation.x, 0.0, 0.0))
	player.global_transform.basis = Basis.from_euler(Vector3(0.0, target_rotation.y, 0.0))

	pan_amount = 0.0
	tilt_amount = 0.0


func _tween_fov(new_fov: float) -> void:
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(camera, "fov", new_fov, 0.3)
