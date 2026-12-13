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

var movement_multipliers:Dictionary[Tower, float]

func add_multiplier(tower: Tower, mult: float) -> void:
	movement_multipliers[tower] = mult
	set_speed()

func remove_multiplier(tower: Tower) -> void:
	movement_multipliers.erase(tower)
	set_speed()

func set_speed() -> void:
	if movement_multipliers.is_empty():
		real_speed = speed
		return
	var min_mult := INF
	for mult in movement_multipliers.values():
		if mult < min_mult:
			min_mult = mult
	real_speed = speed * min_mult
