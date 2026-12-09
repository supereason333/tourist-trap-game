extends Resource
class_name EnemyLib

@export var lib:Dictionary[StringName, PackedScene]

func get_new(id: StringName) -> Enemy:
	var packed: PackedScene = lib.get(id)
	if !packed: return null
	return packed.instantiate()
