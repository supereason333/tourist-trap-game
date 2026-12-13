extends Tower

@onready var timer:Timer = $Timer

var truck:Sprite2D
var salesman:Sprite2D

var cost := 2.0	# damage

var last_hit_pos := Vector2.ZERO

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
	queue_redraw()
	for enemy in overlapping:
		if enemy is Enemy:
			charge_enemy(enemy, cost)
			last_hit_pos = enemy.global_position - global_position
			return
	last_hit_pos = Vector2.ZERO
	timer.stop()

func _draw() -> void:
	if last_hit_pos:
		draw_line(Vector2.ZERO, last_hit_pos, Color.GREEN, 2)
		if salesman:
			salesman.position = last_hit_pos

func upgrade() -> void:
	if upgrade_level >= max_upgrade_level: return
	upgrade_level += 1
	match upgrade_level:
		1:
			cost = 3.0
			$PremiumFruit.show()
		2:
			$Timer.wait_time /= 2
			salesman = $Salesman
			salesman.show()
			var collision:CollisionShape2D = tower_vision.get_child(0)
			collision.shape.radius *= 1.4
			$HoverPreview/VisionDisp.scale *= 1.4
		3:
			cost = 8.0
			truck = $Truck
			truck.show()
			set_process(true)
		4:
			cost = 12
			$Timer.wait_time /= 2
			$NormalSprite.hide()
			$ShopSprite.show()

var truck_rotation := 0.0

func _process(delta: float) -> void:
	truck_rotation += delta * 1.2
	truck.position = Vector2.UP.rotated(truck_rotation) * 30
