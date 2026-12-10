extends Node2D
class_name GameWorld

@export var path_tree_root:PathNode
@export var spawn_controller:SpawnController
@export var movement_controller:MovementController

var points_amount := 0
var points:PackedVector2Array	# end is always index = 0
var connections:PackedInt32Array
var starts:PackedInt32Array
var start_pos:PackedVector2Array
var start_move_dirs:PackedVector2Array

func _ready() -> void:
	initialise_from_path_tree()

	movement_controller.all_enemies_dead.connect(_all_enemies_dead)
	spawn_controller.all_finished.connect(_all_finished)

	Global.lost_revenue_changed.connect(_lost_revenue_changed)

func initialise_from_path_tree() -> void:
	points.clear()
	connections.clear()
	starts.clear()

	_process_path_node(path_tree_root, -1)
	path_tree_root.queue_free()

	points_amount = points.size()

	for i in starts:
		var start := points[i]
		start_pos.append(start)
		var next := points[get_next_point(i)]
		start_move_dirs.append((next - start).normalized())


# recursive function to map nodes onto graph
func _process_path_node(node: PathNode, parent_index: int) -> void:
	var index := points.size()
	points.append(node.global_position)
	connections.append(parent_index)

	var has_children := false
	for child in node.get_children():
		if child is PathNode:
			has_children = true
			_process_path_node(child, index)

	if not has_children:
		starts.append(index)

func _draw() -> void:
	for p in points.size():
		draw_circle(points[p], 10, Color.WHITE)

	for p in points.size():
		if connections[p] == -1: continue
		var to := points[connections[p]]
		draw_line(points[p], to, Color.WHITE, 1)

func get_next_point(cur: int) -> int:
	if cur < 0 or cur >= points_amount: return -1
	return connections[cur]

func _all_enemies_dead() -> void:
	spawn_controller.next_wave()

func _all_finished() -> void:
	print("All finished")

func _lost_revenue_changed(value: float) -> void:
	%LostRevenueLabel.text = "lost: $%s" % value
