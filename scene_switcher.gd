extends Node

var current_scene = null
var selection_index = null

func _ready() -> void:
	var root = get_tree().root
	# Set to initial scene
	current_scene = root.get_child(root.get_child_count() - 1)
	
# SceneSwitcher.switch_scene(scene_path)
func switch_scene(res_path):
	# Switch after operations complete
	call_deferred("_deferred_switch_scene", res_path)
	
func _deferred_switch_scene(res_path):
	# Clear current scene
	current_scene.free()
	var s = load(res_path)
	# Instantiate new scene and add to root tree
	current_scene = s.instantiate()
	get_tree().root.add_child(current_scene)
	get_tree().current_scene = current_scene
	
