extends Area2D
class_name Enemy

@export var speed := 100.0
@export var start_cash := 10.0

var id:StringName
var target: int = 0
var target_pos: Vector2
var move_dir: Vector2
var real_speed:float = 0
var cash:float
