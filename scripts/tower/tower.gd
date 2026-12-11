extends Area2D
class_name Tower

@export var tower_blocker_display:Node2D
@export var tower_vision:Area2D

var disabled := true

func _ready() -> void:
	tower_vision.area_entered.connect(__on_area_entered)
	tower_vision.area_exited.connect(__on_area_exited)

func __on_area_entered(area: Area2D) -> void:
	if area is Enemy:
		_on_enemy_entered(area)

func __on_area_exited(area: Area2D) -> void:
	if area is Enemy:
		_on_enemy_exited(area)


func _on_wave_start(wave: int) -> void:
	pass

func _on_wave_end(wave: int) -> void:
	pass

func _on_enemy_entered(enemy: Enemy) -> void:
	pass

func _on_enemy_exited(enemy: Enemy) -> void:
	pass
