extends Tower

var multipliers:Dictionary[Enemy, float]

func _on_enemy_entered(enemy: Enemy) -> void:
	multipliers[enemy] = 0.5
	enemy.real_speed *= 0.5

func _on_enemy_exited(enemy: Enemy) -> void:
	if !multipliers.has(enemy): return
	enemy.real_speed /= multipliers[enemy]
	multipliers.erase(enemy)

func upgrade() -> void:
	pass
