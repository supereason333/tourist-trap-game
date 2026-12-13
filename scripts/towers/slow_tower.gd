extends Tower

var entry_cost := 10.0
var look_cost := 3.0
var slow_multiplier := 0.8

var hits:PackedVector2Array

func _on_enemy_entered(enemy: Enemy) -> void:
	enemy.add_multiplier(self, slow_multiplier)
	if upgrade_level >= 3:
		charge_enemy(enemy, entry_cost)

func _on_enemy_exited(enemy: Enemy) -> void:
	enemy.remove_multiplier(self)

func upgrade() -> void:
	if upgrade_level >= max_upgrade_level: return
	upgrade_level += 1
	match upgrade_level:
		1:
			slow_multiplier = 0.7
			$Statue.show()
			$BaseSprite.hide()
		2:
			slow_multiplier = 0.6
			$Statue.hide()
			$TajMahal.show()
		3:	# entry cost
			$Ticket.show()
		4:	# ai eye tracking
			$Timer.start()
			$Cameras.show()

func _on_timeout() -> void:
	hits.clear()
	queue_redraw()
	for area in tower_vision.get_overlapping_areas():
		if area is Enemy:
			charge_enemy(area, look_cost)
			hits.append(area.global_position - global_position)

func _draw() -> void:
	for point in hits:
		draw_line(Vector2.ZERO, point, Color.GREEN, 2)
