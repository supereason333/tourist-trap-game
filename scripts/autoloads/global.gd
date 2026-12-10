extends Node

signal lost_revenue_changed(value: float)

@export var enemy_lib:EnemyLib
@export var tower_lib:TowerLib

var lost_revenue := 0.0:
	set(value):
		lost_revenue = value
		lost_revenue_changed.emit(value)
var cash := 0.0
