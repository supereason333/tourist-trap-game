extends Control
class_name Fish

@onready var label:Label = $Control/Label

var text:String:
	set(value):
		text = value
		if !is_node_ready(): return
		if !text:
			hide()
		else:
			show()
			label.text = text

func _ready() -> void:
	if text:
		label.text = text
		show()
	else:
		hide()
