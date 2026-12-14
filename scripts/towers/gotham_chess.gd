extends Tower

@onready var timer:Timer = $Timer
@onready var eye1:Node2D = $Eye1
@onready var eye2:Node2D = $Eye2
@onready var eye_draw:Node2D = $EyeDraw

var cost := 9999999999999999.0	# damage

func _tower_init() -> void:
	set_process(false)

func _on_enemy_entered(_enemy: Enemy) -> void:
	if timer.is_stopped():
		timer.start()
		_on_timeout()

func _on_enemy_exited(_enemy: Enemy) -> void:
	pass

func _on_timeout() -> void:
	var overlapping := tower_vision.get_overlapping_areas()
	eye_draw.queue_redraw()
	for enemy in overlapping:
		if enemy is Enemy:
			charge_enemy(enemy, cost)
			eye_draw.last_hit_pos = enemy.global_position - global_position
			return
	eye_draw.last_hit_pos = Vector2.ZERO
	timer.stop()

func upgrade() -> void:
	if upgrade_level >= max_upgrade_level: return
	upgrade_level += 1
