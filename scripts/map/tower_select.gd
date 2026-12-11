extends GridContainer

@onready var towers:TowerMngr = %Towers

func _ready() -> void:
	for child in get_children(): child.queue_free()
	for tower in Global.tower_lib.lib.keys():
		var master := Global.tower_lib.lib[tower]
		var img := TextureRect.new()
		img.texture = master.texture
		img.expand_mode = TextureRect.EXPAND_FIT_WIDTH
		add_child(img)
		var btn = Button.new()
		btn.text = tower
		btn.pressed.connect(_pressed.bind(tower))
		add_child(btn)
		var label := Label.new()
		label.text = "$%s" % master.start_cost
		add_child(label)

func _pressed(tower: StringName) -> void:
	towers.preview_placed_tower(tower)
