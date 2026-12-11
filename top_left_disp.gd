extends VBoxContainer

@onready var cash_label:Label = $CashLabel

func _process(delta: float) -> void:
	cash_label.text = "Cash: $%s" % Global.cash
