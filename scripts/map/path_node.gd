@tool
extends Node2D
class_name PathNode

const MARKER_RADIUS := 10
const CONNECT_LINE_EDGE_BREAK := 10

@export var global_move := true

var path_children: Array[PathNode] = []
var children_relative_pos := PackedVector2Array()
var next: PathNode

var _applying := false


func _ready() -> void:
	tree_entered.connect(update)
	child_entered_tree.connect(_child_entered_tree)
	child_exiting_tree.connect(_child_exiting_tree)
	set_notify_local_transform(true)

	update()

	var f := get_finish()
	for child in get_children():
		if child is PathNode and not path_children.has(child):
			path_children.append(child)
			children_relative_pos.append(child.global_position - f.global_position)


func get_finish() -> PathNode:
	var node := self
	while node.get_parent() is PathNode:
		node = node.get_parent()
	return node


func update() -> void:
	next = get_parent() as PathNode
	queue_redraw()


func _draw() -> void:
	if !next and path_children.is_empty():  # invalid
		draw_circle(Vector2.ZERO, MARKER_RADIUS, Color.RED, false, 1)
		return
	elif !next:  # finish
		draw_circle(Vector2.ZERO, MARKER_RADIUS, Color.GREEN)
		return
	elif path_children.is_empty():  # start
		draw_circle(Vector2.ZERO, MARKER_RADIUS, Color.GREEN, false, 1)
	else:
		draw_circle(Vector2.ZERO, MARKER_RADIUS, Color.WHITE)

	var to_next := to_local(next.global_position)
	if to_next.length_squared() < pow(CONNECT_LINE_EDGE_BREAK * 2, 2):
		return
	var start := to_next.normalized() * CONNECT_LINE_EDGE_BREAK
	var end := to_next - start
	draw_line(start, end, Color.WHITE)


func _notification(what: int) -> void:
	if what != NOTIFICATION_LOCAL_TRANSFORM_CHANGED:
		return

	update()
	if next:
		next._child_pos_changed(self)

	var f := get_finish()
	if global_move:
		_applying = true
		for i in path_children.size():
			path_children[i].global_position = children_relative_pos[i] + f.global_position
			path_children[i].update()
		_applying = false
	else:
		_refresh_relative(f)


func _child_entered_tree(child: Node) -> void:
	if child is PathNode:
		if path_children.has(child):
			return
		path_children.append(child)
		children_relative_pos.append(child.global_position - get_finish().global_position)
		update()


func _refresh_relative(f: PathNode) -> void:
	for i in path_children.size():
		var c := path_children[i]
		children_relative_pos[i] = c.global_position - f.global_position
		c._refresh_relative(f)

func _child_exiting_tree(child: Node) -> void:
	if child is PathNode:
		var i := path_children.find(child)
		if i == -1:
			return
		path_children.remove_at(i)
		children_relative_pos.remove_at(i)
		update()


func _child_pos_changed(child: PathNode) -> void:
	if _applying:
		return
	var i := path_children.find(child)
	if i == -1:
		return
	children_relative_pos[i] = child.global_position - get_finish().global_position
