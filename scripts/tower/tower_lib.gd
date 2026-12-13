extends Resource
class_name TowerLib

@export var lib:Dictionary[StringName, TowerLibMaster]

func get_tower(id:StringName) -> Tower:
	var t: TowerLibMaster = lib.get(id)
	if !t: return null
	var tower:Tower = t.scene.instantiate()
	tower.set_process(false)
	tower.set_physics_process(false)
	tower.disabled = true
	tower.id = id
	tower.max_upgrade_level = t.upgrades.size()
	return tower

func get_tower_preview(id:StringName) -> Tower:
	var t: TowerLibMaster = lib.get(id)
	if !t: return null
	var preview:Node2D = t.preview_scene.instantiate()
	return preview
