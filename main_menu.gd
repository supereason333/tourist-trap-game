extends Control

@onready var checkbox:CheckBox = $CheckBox

func _ready() -> void:
	Global.cash = 0
	Global.lost_revenue = 0

func _on_button_pressed() -> void:
	Global.skip_fish = checkbox.button_pressed
	get_tree().change_scene_to_file("uid://xvxmqh8qamdq")
