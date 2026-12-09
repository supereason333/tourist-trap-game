extends Node
class_name MovementController

@export var spawn_node:Node2D

var world:GameWorld

func _ready() -> void:
	if owner is GameWorld:
		world = owner
	else:
		queue_free()

func _physics_process(delta: float) -> void:
	for enemy in spawn_node.get_children():
		if enemy is Enemy:
			var to_next:Vector2 = enemy.target_pos - enemy.position
			var travel:float = delta * enemy.speed
			if to_next.length_squared() <= travel * travel:
				enemy.position = enemy.target_pos
				enemy.target = world.get_next_point(enemy.target)
				if enemy.target == -1:	# reached end
					enemy.queue_free()
					world.lost_revenue += enemy.cash
					continue
				enemy.target_pos = world.points[enemy.target]
				enemy.move_dir = (enemy.target_pos - enemy.position).normalized()
			else:
				enemy.position += enemy.move_dir * travel
