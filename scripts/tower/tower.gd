extends Area2D
class_name Tower

@export var tower_blocker_display:Node2D
@export var tower_vision:Area2D
@export var tower_hover_preview:Node2D

var disabled := true
var total_charged := 0.0
var id:StringName
var upgrade_level := 0
var max_upgrade_level := 0

var selected := 0:
	set(value):
		selected = value
		if selected > 0:
			tower_hover_preview.show()
		else:
			tower_hover_preview.hide()

func _ready() -> void:
	if tower_vision:
		tower_vision.area_entered.connect(__on_area_entered)
		tower_vision.area_exited.connect(__on_area_exited)
		var collision:CollisionShape2D = tower_vision.get_child(0)
		collision.shape = collision.shape.duplicate()
	tower_hover_preview.hide()
	_tower_init()

func _tower_init() -> void:
	pass

func __on_area_entered(area: Area2D) -> void:
	if area is Enemy:
		_on_enemy_entered(area)

func __on_area_exited(area: Area2D) -> void:
	if area is Enemy:
		_on_enemy_exited(area)

func _on_enemy_entered(enemy: Enemy) -> void:
	pass

func _on_enemy_exited(enemy: Enemy) -> void:
	pass

func upgrade() -> void:
	pass

func charge_enemy(enemy:Enemy, cost:float) -> void:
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
