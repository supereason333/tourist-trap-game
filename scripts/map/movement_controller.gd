extends Node
class_name MovementController

signal all_enemies_dead

@export var spawn_node:Node2D

var world:GameWorld
var alive := false

func _ready() -> void:
	if owner is GameWorld:
		world = owner
	else:
		queue_free()

func _physics_process(delta: float) -> void:
	var children = spawn_node.get_children()
	if children.is_empty():
		if alive:
			alive = false
			all_enemies_dead.emit()
		return
	for enemy in children:
		if enemy is Enemy:
			alive = true
			var to_next:Vector2 = enemy.target_pos - enemy.position
			var travel:float = delta * enemy.real_speed
			if to_next.length_squared() <= travel * travel:
				enemy.position = enemy.target_pos
				enemy.target = world.get_next_point(enemy.target)
				if enemy.target == -1:	# reached end
					enemy.queue_free()
					Global.lost_revenue += enemy.cash
					continue
				enemy.target_pos = world.points[enemy.target]
				enemy.move_dir = (enemy.target_pos - enemy.position).normalized()
			else:
				enemy.position += enemy.move_dir * travel
