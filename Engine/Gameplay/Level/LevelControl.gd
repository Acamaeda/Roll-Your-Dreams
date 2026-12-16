@tool
extends Node
class_name LevelControl
@export_range(0, 2222, 1e-14, "or_greater", "or_less", "hide_control") var level_scale: float = 1.0:
	set(val):
		var parent = get_parent()
		if parent is Node3D:
			var newscale = map_scale/val
			parent.scale = Vector3(newscale, newscale, newscale)
		level_scale = val
		size_ratio = map_scale/level_scale
		magic_scale = level_scale/map_scale/map_scale
@export_range(0, 2222, 1e-14, "or_greater", "or_less", "hide_control") var map_scale: float = 1.0

var size_ratio
var magic_scale

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	size_ratio = map_scale/level_scale
	magic_scale = level_scale/map_scale/map_scale

func end_level(_mode = 0):
	if (!_mode):
		_mode = get_node("Level Rules").get_end_status()
	get_node("Counters/time").rate = 0
	var player = get_tree().get_first_node_in_group("Player")
	player.get_node("Collector").monitoring=false
	player.stopped = true
	if (_mode == Utils.endings.LOSE):
		get_node("Bad Ending").trigger()
	else:
		var results = UI.get_node("ResultScreen")
		results.visible = true
		var anim : AnimationPlayer = results.get_node("AnimationPlayer") 
		anim.play("ShowResults")
		get_node("Ending").trigger()
