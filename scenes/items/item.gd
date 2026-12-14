@icon("uid://cu2y1veyqsdu6")
extends Node3D
class_name Item

var being_held:bool = false : set = set_being_held
var meshes:Array[MeshInstance3D] = []

#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	for child:Node in find_children("*","MeshInstance3D"):
		if child is MeshInstance3D:
			meshes.append(child)
	set_use_z_clip_scale(true)

#-----------------------------------------
# Local Functions
#-----------------------------------------
func set_being_held(new_state:bool) -> void:
	if being_held == new_state: return
	being_held = new_state
	for mesh:MeshInstance3D in meshes:
		for i:int in mesh.get_surface_override_material_count():
			var new_material:= mesh.get_active_material(i).duplicate() as BaseMaterial3D
			if being_held: new_material.z_clip_scale = 0.5
			else: new_material.z_clip_scale = 1.0
			mesh.set_surface_override_material(i, new_material)

func set_use_z_clip_scale(new_state:bool) -> void:
	for mesh:MeshInstance3D in meshes:
		for i:int in mesh.get_surface_override_material_count():
			var new_material:= mesh.get_active_material(i).duplicate() as BaseMaterial3D
			if new_material.use_z_clip_scale == false:
				new_material.use_z_clip_scale = new_state
			mesh.set_surface_override_material(i, new_material)

#-----------------------------------------
# Signal Functions
#-----------------------------------------
