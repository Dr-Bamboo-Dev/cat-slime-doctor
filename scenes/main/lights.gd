class_name Lights extends Node3D

@export var sun: DirectionalLight3D
@export var world_environment: WorldEnvironment

var day_sky: Color = Color("62748c")
var night_sky: Color = Color("b64d2f")
func _ready() -> void:
	TimeHandler.day_started.connect(_start_day)
	TimeHandler.day_ended.connect(_end_day)
	
	_end_day()


func _start_day() -> void:
	sun.light_energy = 1.0


func _end_day() -> void:
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(sun, "light_energy", 0.1, 5.0)
	tween.parallel().tween_property(world_environment.environment, "sky:sky_material:sky_top_color", night_sky, 2.0)
	tween.parallel().tween_property(world_environment.environment, "background_energy_multiplier", 0.0, 5.0)
	#light_energy = 0.0
