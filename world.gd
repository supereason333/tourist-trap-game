extends Node2D

@export var path_tree_root:PathNode

var points:PackedVector2Array	# end is always index = 0
var connections:PackedInt32Array
var starts:PackedInt32Array

func _ready() -> void:
	initialise_from_path_tree()

func initialise_from_path_tree() -> void:
	points.clear()
	connections.clear()
	starts.clear()

	_process_path_node(path_tree_root, -1)
	path_tree_root.queue_free()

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
