extends Node

signal lost_revenue_changed(value: float)
signal wave_started(wave: int)
signal game_lost

@export var enemy_lib:EnemyLib
@export var tower_lib:TowerLib

var lost_revenue_limit := 150.0
var lost_revenue := 0.0:
	set(value):
		lost_revenue = value
		lost_revenue_changed.emit(value)
		if lost_revenue > lost_revenue_limit:
			game_lost.emit()

var cash := 0.0

var skip_fish := false
