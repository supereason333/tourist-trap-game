extends Tower

@onready var label:Label = $LabelMove/Label
@onready var label_move:Control = $LabelMove

var wave_money := 25.0

func _tower_init() -> void:
	Global.wave_started.connect(_wave_started)
	label_move.hide()

func _wave_started(_wave: int) -> void:
	Global.cash += wave_money
	total_charged += wave_money
	label_move.show()
	label_move.modulate.a = 1
	label_move.position = Vector2.ZERO
	create_tween().tween_property(label_move, "position:y", -40, 1)
	create_tween().tween_property(label_move, "modulate:a", 0, 1).finished.connect(label_move.hide)

func upgrade() -> void:
	if upgrade_level >= max_upgrade_level: return
	upgrade_level += 1
	match upgrade_level:
		1:
			wave_money = 50
		2:
			wave_money = 100
		3:
			wave_money = 200
		4:
			wave_money = 350
	label.text = "$%s" % wave_money
