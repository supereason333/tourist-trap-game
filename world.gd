extends Node2D

@export var map_point_nodes:Dictionary[Marker2D, Marker2D]	# point then next
@export var start_point_nodes:Array[Marker2D]
@export var end_point_node:Marker2D

var mdata:MapData

func _ready() -> void:
	mdata = MapData.new()

# 	var i := 0
# 	for current in map_point_nodes.keys():
# 		var next = map_point_nodes[current]
# 		map_points.append(current.position)
# 		if next:
# 			var next_index := map_point_nodes.keys().find(next)
# 			point_connections.append(next_index)
# 		else:
# 			point_connections.append(-1)
#
# 		var c := start_point_nodes.find(current)
# 		if c != -1:
# 			start_points.append(i)
# 		elif end_point_node == current:
# 			end_point = i
#
# 		i += 1

func _draw() -> void:
	for p in mdata.map_points.size():
		if mdata.point_connections[p] != -1:
			draw_line(mdata.map_points[p], mdata.map_points[mdata.point_connections[p]], Color.WHITE)
	for p in mdata.map_points.size():
		if mdata.start_points.has(p):
			draw_circle(mdata.map_points[p], 3, Color.GREEN)
		elif mdata.end_point == p:
			draw_circle(mdata.map_points[p], 3, Color.RED)
		else:
			draw_circle(mdata.map_points[p], 3, Color.WHITE)
