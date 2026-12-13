extends Resource
class_name EnemyLib

@export var lib:Dictionary[StringName, PackedScene]

func get_new(id: StringName) -> Enemy:
	var packed: PackedScene = lib.get(id)
	if !packed: return null
	var enemy:Enemy = packed.instantiate()
	enemy.cash = enemy.start_cash
	enemy.id = id
	return enemy
