extends Node2D
class_name TowerMngr

@onready var tower_previewer:Node2D = $TowerPreviewer
@onready var placement_markers:CanvasGroup = %MapPlacementMarker
@onready var tower_previewer_area:Area2D = $TowerPreviewer/Area2D
@onready var tower_selecter:Area2D = $TowerSelecter

@onready var hover_disp:PanelContainer = $TowerSelecter/EnemyHoverDisp
@onready var hover_disp_label:Label = $TowerSelecter/EnemyHoverDisp/VBox/Label
@onready var hover_disp_progress:ProgressBar = $TowerSelecter/EnemyHoverDisp/VBox/ProgressBar
@onready var hover_disp_name_label:Label = $TowerSelecter/EnemyHoverDisp/VBox/NameLabel

@onready var tower_upgrader:TowerUpgrader = %TowerUpgrader

var can_place := false
var previewing_tower := false
var preview_tower:StringName
var preview_display_tower:Node2D

var hover_enemy:Enemy

func _ready() -> void:
	tower_selecter.area_entered.connect(_selecter_area_entered)
	tower_selecter.area_exited.connect(_selecter_area_exited)

func preview_placed_tower(tower: StringName) -> void:
	if !Global.tower_lib.lib.has(tower): return

	for child in get_children():
		if child is Tower:
			child.tower_blocker_display.show()

	preview_tower = tower
	previewing_tower = true
	tower_previewer.show()
	placement_markers.show()
	if preview_display_tower:
		preview_display_tower.queue_free()
	preview_display_tower = Global.tower_lib.get_tower_preview(tower)
	tower_previewer.add_child(preview_display_tower)

func cancel_preview() -> void:
	if !previewing_tower: return

	for child in get_children():
		if child is Tower:
			child.tower_blocker_display.hide()

	preview_tower = &""
	previewing_tower = false
	tower_previewer.hide()
	placement_markers.hide()
	if preview_display_tower:
		preview_display_tower.queue_free()
		preview_display_tower = null

func try_place_tower(tower: StringName, pos: Vector2) -> bool:
	var master:TowerLibMaster = Global.tower_lib.lib.get(tower)
	if !master: return false
	if master.start_cost > Global.cash: return false
	if !can_place: return false
	Global.cash -= master.start_cost
	var tower_node := Global.tower_lib.get_tower(tower)
	tower_node.position = pos
	add_child(tower_node)
	return true

func remove_tower(tower: Tower) -> void:
	for child in get_children():
		if child == tower:
			child.queue_free()

func _physics_process(_delta: float) -> void:
	tower_selecter.position = get_local_mouse_position()

	if previewing_tower:
		if Input.is_action_just_pressed("ui_cancel"):
			cancel_preview()
			return
		if !tower_previewer_area.get_overlapping_areas().is_empty():
			can_place = false
			tower_previewer.modulate = Color.RED
		else:
			can_place = true
			tower_previewer.modulate = Color.WHITE
		tower_previewer.position = get_local_mouse_position()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:

			if previewing_tower:
				if try_place_tower(preview_tower, tower_previewer.position):
					cancel_preview()
				else:
					pass
			else:
				var overlapping = tower_selecter.get_overlapping_areas()
				var tower:Tower
				for area in overlapping:
					if area is Tower:
						tower = area
						break
				if tower:
					print(tower)
					tower_upgrader.show_panel(tower)

func _process(_delta: float) -> void:
	if hover_enemy:
		if !is_instance_valid(hover_enemy):
			hover_enemy = null
			hover_disp.hide()
			return
		hover_disp_label.text = "$%s / $%s" % [hover_enemy.cash, hover_enemy.start_cash]
		hover_disp_progress.value = hover_enemy.cash
		hover_disp_progress.max_value = hover_enemy.start_cash


func _selecter_area_entered(area:Area2D) -> void:
	if area is Tower:
		area.tower_hover_preview.show()
	elif area is Enemy:
		hover_disp.show()
		hover_enemy = area
		hover_disp_name_label.text = area.id

func _selecter_area_exited(area:Area2D) -> void:
	if area is Tower:
		area.tower_hover_preview.hide()
	elif area is Enemy:
		for enemy in tower_selecter.get_overlapping_areas():
			if enemy is Enemy:
				hover_enemy = enemy
				hover_disp_name_label.text = enemy.id
				return
		hover_disp.hide()
		hover_enemy = null
