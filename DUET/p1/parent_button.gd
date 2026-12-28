extends Node2D
class_name p1_arrow

@export var arrow_speed : float = 1.0 # Time in seconds to travel the full path

var path_curve: Curve2D
var path_node: Path2D
var elapsed: float = 0.0

func _ready() -> void:
	var current = get_parent()
	while current != null:
		if current is Path2D:
			path_node = current
			path_curve = current.curve
			break
		current = current.get_parent()
	
	if path_curve and path_curve.get_baked_length() > 0.0:
		global_position = path_node.to_global(path_curve.sample_baked(0.0))

func _process(delta: float) -> void:
	if not is_instance_valid(path_node) or path_curve == null or arrow_speed <= 0.0:
		return
	
	elapsed += delta
	var ratio = clamp(elapsed / arrow_speed, 0.0, 1.0)
	var distance = ratio * path_curve.get_baked_length()
	global_position = path_node.to_global(path_curve.sample_baked(distance))
	
	if ratio >= 1.0:
		queue_free()
		
