extends StateMachine

var cat:Cat = null

#-----------------------------------------
# Inherited Functions
#-----------------------------------------
func _ready() -> void:
	get_tree().root.ready.connect(_on_tree_ready)

#-----------------------------------------
# Local Functions
#-----------------------------------------


#-----------------------------------------
# Signal Functions
#-----------------------------------------
func _on_tree_ready() -> void:
	cat = get_tree().current_scene.get_node_or_null("Cat")
	if cat == null: push_error("Cat not found!")
	CatState.cat = cat
