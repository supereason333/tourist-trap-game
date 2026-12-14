extends Node2D

@onready var eye1:Node2D = $"../Eye1"
@onready var eye2:Node2D = $"../Eye2"

var last_hit_pos := Vector2.ZERO

func _draw() -> void:
	if last_hit_pos:
		draw_line(eye1.position, last_hit_pos, Color.RED, 5)
		draw_line(eye2.position, last_hit_pos, Color.RED, 5)
