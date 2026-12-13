@icon("res://assets/textures/Icons/cat.svg")
extends Node3D
class_name Cat

const expressions:Dictionary[StringName,Vector3] = {
	&"happy": Vector3(0.0, 0.0, 0.0),
	&"sad": Vector3(0.25, 0.0, 0.0),
	&"wince": Vector3(0.5, 0.0, 0.0),
	&"drowsy": Vector3(0.75, 0.0, 0.0),
	&"hot": Vector3(0.0, 0.25, 0.0),
	&"cold": Vector3(0.25, 0.25, 0.0),
	&"asleep_inhale": Vector3(0.5, 0.25, 0.0),
	&"asleep_exhale": Vector3(0.5, 0.75, 0.0),
	&"asleep_disturbed": Vector3(0.25, 0.5, 0.0),
	&"asleep_zen": Vector3(0.25, 0.75, 0.0),
	&"elated": Vector3(0.75, 0.25, 0.0),
	&"joyful": Vector3(0.0, 0.5, 0.0),
	&"weary": Vector3(0.5, 0.5, 0.0),
	&"cough": Vector3(0.75, 0.5, 0.0),
	&"disagreeable": Vector3(0.0, 0.75, 0.0),
	&"warm_smile": Vector3(0.75, 0.75, 0.0),
}
static var expressions_array:Array[StringName] = []
var current_expression:StringName = &"happy" :
	set(new_expression):
		current_expression = new_expression
		cat_mesh.mesh.surface_get_material(1).uv1_offset = expressions[new_expression]

@onready var cat_mesh:MeshInstance3D = $Head


#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _init() -> void:
	expressions_array = expressions.keys().duplicate()

#func _input(event: InputEvent) -> void:
#	# For debugging perposes
#	if event.is_action_pressed("interact"):
#		var current_expression_index:int = expressions_array.find(current_expression)
#		current_expression = expressions_array[(current_expression_index + 1)%expressions.size()]
#		#print(current_expression)

#-----------------------------------------
# Local Functions
#-----------------------------------------


#-----------------------------------------
# Signal Functions
#-----------------------------------------
