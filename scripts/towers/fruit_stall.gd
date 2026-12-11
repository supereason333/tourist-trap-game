extends Tower

@onready var timer:Timer = $Timer

var cost := 5.0

func _on_enemy_entered(_enemy: Enemy) -> void:
	if timer.is_stopped():
		timer.start()
		_on_timeout()

func _on_enemy_exited(_enemy: Enemy) -> void:
	pass

func _on_timeout() -> void:
	var overlapping := tower_vision.get_overlapping_areas()
	for enemy in overlapping:
		if enemy is Enemy:
			if enemy.cash <= cost:
				enemy.queue_free()
				Global.cash += enemy.cash
				enemy.cash = 0
				# world cash update
			else:
				enemy.cash -= cost
				Global.cash += cost
			return
	timer.stop()
