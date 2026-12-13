extends Tower

@onready var timer:Timer = $Timer

var cost := 1.0	# damage

var last_hit_pos := Vector2.ZERO

func _on_enemy_entered(_enemy: Enemy) -> void:
	if timer.is_stopped():
		timer.start()
		_on_timeout()

func _on_enemy_exited(_enemy: Enemy) -> void:
	pass

func _on_timeout() -> void:
	var overlapping := tower_vision.get_overlapping_areas()
	queue_redraw()
	for enemy in overlapping:
		if enemy is Enemy:
			if enemy.cash <= cost:
				enemy.queue_free()
				Global.cash += enemy.cash
				total_charged += enemy.cash
				enemy.cash = 0
				# world cash update
			else:
				enemy.cash -= cost
				Global.cash += cost
				total_charged += cost
			last_hit_pos = enemy.global_position - global_position
			return
	last_hit_pos = Vector2.ZERO
	timer.stop()

func _draw() -> void:
	if last_hit_pos:
		draw_line(Vector2.ZERO, last_hit_pos, Color.GREEN, 2)
