extends Node2D
class_name GameWorld

const PATH_UNPLACABLE_RADIUS := 20

@export var path_tree_root:PathNode
@export var spawn_controller:SpawnController
@export var movement_controller:MovementController

@onready var wave_info_label:Label = %WaveInfoLabel
@onready var wave_timeout_timer:Timer = $WaveTimeout
@onready var fish:Fish = %Fish

var points_amount := 0
var points:PackedVector2Array	# end is always index = 0
var connections:PackedInt32Array
var starts:PackedInt32Array
var start_pos:PackedVector2Array
var start_move_dirs:PackedVector2Array

var between_waves := false

func _ready() -> void:
	initialise_from_path_tree()

	Global.game_lost.connect(_game_lost)

	movement_controller.all_enemies_dead.connect(_all_enemies_dead)
	spawn_controller.all_finished.connect(_all_finished)
	spawn_controller.wave_finished.connect(_on_wave_finished)

	if !Global.skip_fish:
		fish.text = "Hey!"
		await wait(3)
		fish.text = "You see that?"
		flash_circle()
		await wait(3)
		fish.text = "That's Canton Tower, major tourist spot"
		await wait(3)
		fish.text = "Major issue though,"
		await wait(2)
		fish.text = "We are not making enough cash"
		await wait(2)
		fish.text = "Tourists come and see it then leaves"
		await wait(2)
		fish.text = "With all their remaining cash of course"
		await wait(2)
		fish.text = "You see where im going right?"
		await wait(2)
		fish.text = "We need to open shops and charge these tourists of all their money"
		await wait(2)
		fish.text = "BEFORE they get to the tower, otherwise we risk losing profit!"
		await wait(2)
		fish.text = "Heres $140 to get you started"
		Global.cash += 140
		await wait(2)
		fish.hide()
	else:
		Global.cash += 140

	var arrows:Node2D = $Arrows
	for i in range(5, 0, -1):
		wave_info_label.text = "Wave 0 starting in %d seconds" % i
		arrows.visible = !arrows.visible
		await wait(1)
	arrows.hide()

	wave_info_label.text = ""
	spawn_controller.next_wave()

func flash_circle() -> void:
	var circle:Sprite2D = $Circle
	circle.hide()
	for i in 18:
		circle.visible = !circle.visible
		await wait(0.2)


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

	var path_area:Area2D = $PathArea
	var circle_shape := CircleShape2D.new()
	circle_shape.radius = PATH_UNPLACABLE_RADIUS

	var placement_markers:Node2D = $MapPlacementMarker

	var round_mesh := SphereMesh.new()
	round_mesh.radius = 1
	round_mesh.height = 2
	round_mesh.radial_segments = 4
	round_mesh.rings = 8

	var square_mesh := QuadMesh.new()

	for p in points.size():
		var point := points[p]

		var round_collision := CollisionShape2D.new()
		round_collision.shape = circle_shape
		round_collision.position = point
		path_area.add_child(round_collision)

		var round_instance := MeshInstance2D.new()
		round_instance.mesh = round_mesh
		round_instance.scale = Vector2.ONE * PATH_UNPLACABLE_RADIUS
		round_instance.position = point
		placement_markers.add_child(round_instance)

		if connections[p] == -1: continue
		var next := points[connections[p]]

		var dist := point.distance_to(next)
		var angle := point.angle_to_point(next)
		var mid:Vector2 = (point + next) / 2

		var path_collision := CollisionShape2D.new()
		var rect_shape := RectangleShape2D.new()
		rect_shape.size = Vector2(
			dist,
			PATH_UNPLACABLE_RADIUS * 2
		)
		path_collision.shape = rect_shape
		path_collision.rotation = angle
		path_collision.position = mid
		path_area.add_child(path_collision)

		var square_instance := MeshInstance2D.new()
		square_instance.mesh = square_mesh
		square_instance.scale = Vector2(
			dist,
			PATH_UNPLACABLE_RADIUS * 2
		)
		square_instance.rotation = angle
		square_instance.position = mid
		placement_markers.add_child(square_instance)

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
	if spawn_controller.spawning: return
	next_wave()

func _on_wave_finished(_w:int) -> void:
	if $Enemies.get_children().is_empty():
		next_wave()

func next_wave() -> void:
	if between_waves: return
	between_waves = true

	match spawn_controller.current_wave:
		0:
			if Global.lost_revenue:
				fish.text = "Wow, you managed to lose us cash this quick"
			else:
				fish.text = "Nicely done"
			await wait(2)
			fish.text = "Heres $70"
			Global.cash += 70
			await wait(2)
			fish.hide()
		_:
			pass

	for i in range(3, 0, -1):
		wave_info_label.text = "Wave %d starting in %d seconds" % [spawn_controller.current_wave + 1, i]
		await wait(1)

	spawn_controller.next_wave()
	wave_info_label.text = ""
	wave_timeout_timer.start()

	between_waves = false

func _all_finished() -> void:
	print("All finished")

	fish.text = "Wow, you did it!"
	await wait(3)
	fish.text = "You actually made me so much money thank you"
	await wait(3)
	fish.text = "ok good bye now"
	await wait(3)

	get_tree().change_scene_to_file('uid://wwh8rvsb38w4')

func wait(secs:float) -> void:
	await get_tree().create_timer(secs).timeout

func _on_wave_timeout_timeout() -> void:
	next_wave()

func _game_lost() -> void:
	print("game lost :(")
	$Enemies.queue_free()
	$SpawnController.queue_free()
	$MovementController.queue_free()
	$WaveTimeout.queue_free()

	fish.text = "You lost us too much money, unacceptable"

	await get_tree().create_timer(5).timeout

	get_tree().change_scene_to_file("uid://beh36bn3fglrl")
