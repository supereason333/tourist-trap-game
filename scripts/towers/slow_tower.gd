extends Tower

var multipliers:Dictionary[Enemy, float]

var entry_cost := 10.0
var cost := 0.0
var slow_multiplier := 0.9

func _on_enemy_entered(enemy: Enemy) -> void:
	multipliers[enemy] = 0.5
	enemy.real_speed *= 0.5

	if upgrade_level >= 3:
		charge_enemy(enemy, entry_cost)

func _on_enemy_exited(enemy: Enemy) -> void:
	if !multipliers.has(enemy): return
	enemy.real_speed /= multipliers[enemy]
	multipliers.erase(enemy)

func upgrade() -> void:
	if upgrade_level >= max_upgrade_level: return
	upgrade_level += 1
	match upgrade_level:
		1:
			slow_multiplier = 0.8
		2:
			slow_multiplier = 0.7
		3:	# entry cost
			pass
		4:	# ai eye tracking
			pass
