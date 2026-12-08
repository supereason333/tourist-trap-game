extends Resource
class_name MapData
# stores data for maps

var map_points:PackedVector2Array	# points connecting the map
var point_connections:PackedInt32Array	# connection between points, creates path
var start_points:PackedInt32Array	# points where enemies start
var end_point:int	# end
