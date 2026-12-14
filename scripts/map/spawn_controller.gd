extends Node
class_name SpawnController

signal wave_finished(wave: int)
signal wave_started(wave: int)
signal all_finished

@export var spawn_node:Node2D

var current_wave = -1
var spawning := false

var world:GameWorld

func _ready() -> void:
	if owner is GameWorld:
		world = owner
	else:
		queue_free()
		return

	wave_started.connect(Global.wave_started.emit)

func spawn_wave(_wave: int) -> bool:
	return false

func next_wave():
	await get_tree().process_frame
	@warning_ignore("redundant_await")
	if !await spawn_wave(current_wave + 1):
		all_finished.emit()

func wait(secs:float) -> void:
	await get_tree().create_timer(secs).timeout

func spawn(id: StringName, start: int = 0, amount: int = 1, secs: float = 1.0) -> void:
	if amount < 1: return
	if amount == 1:
		spawn_singular(id, start)
	else:
		for i in amount:
			spawn_singular(id, start)
			await wait(secs)

func spawn_singular(id: StringName, start: int = 0) -> void:
	var enemy := Global.enemy_lib.get_new(id)
	if !enemy: return
	enemy.position = world.start_pos[start]
	enemy.target = world.get_next_point(world.starts[start])
	enemy.move_dir = world.start_move_dirs[start]
	enemy.target_pos = world.points[enemy.target]
	enemy.real_speed = enemy.speed

	spawn_node.add_child(enemy)
