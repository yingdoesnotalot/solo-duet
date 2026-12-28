extends Node2D

var t := 0.0
@onready var p1_area_2d: Area2D = $p1_detector/Area2D
@onready var p2_area_2d: Area2D = $p2_detector/Area2D
@onready var generator_right: Node2D = $Path2D4/PathFollow2D/generator_right
@onready var generator_left: Node2D = $Path2D/PathFollow2D/generator_left
@onready var generator_2right: Node2D = $Path2D2/PathFollow2D/generator_2right
@onready var generator_2left: Node2D = $Path2D3/PathFollow2D/generator_2left

func _input(event: InputEvent) -> void: #what the person pressed
	if event.is_action_pressed("test"):
		generator_left.make_arrow()
		generator_2left.make_arrow()
	if event.is_action_pressed("test_1"):
		generator_right.make_arrow()
		generator_2right.make_arrow()
	
	# PLAYER 1
	if Input.is_action_just_pressed("p1_right"):
		press_arrow(p1_area_2d, generator_right, "right", "right")
	if Input.is_action_just_pressed("p1_left"):
		press_arrow(p1_area_2d, generator_left, "left", "left")

	# PLAYER 2
	if Input.is_action_just_pressed("p2_right"):
		press_arrow(p2_area_2d, generator_2right, "p2_right", "righted")
	if Input.is_action_just_pressed("p2_left"):
		press_arrow(p2_area_2d, generator_2left, "p2_left", "lefted")

func press_arrow(detector: Area2D, generator: Node2D, arrow_name: String, message: String) -> void:
	# 1. If the arrow is inside the hit-zone, hit and delete THAT exact arrow
	for area in detector.get_overlapping_areas():
		if area.name == arrow_name:
			print("HIT: ", message)
			area.get_parent().queue_free()
	# 2. If pressed outside the hit-zone, delete the oldest spawned arrow in the generator
	for child in generator.get_children():
		if not child.is_queued_for_deletion():
			child.queue_free()
			break
