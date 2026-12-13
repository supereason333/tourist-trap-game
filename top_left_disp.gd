extends VBoxContainer

@onready var cash_label:Label = $CashLabel
@onready var progressbar:ProgressBar = $ProgressBar

func _ready() -> void:
	Global.lost_revenue_changed.connect(_lost_revenue_changed)
	progressbar.max_value = Global.lost_revenue_limit
	$LostRevenueLabel.text = "lost: $0.0 / $%s" % Global.lost_revenue_limit

func _process(_delta: float) -> void:
	cash_label.text = "Cash: $%s" % Global.cash

func _lost_revenue_changed(value: float) -> void:
	$LostRevenueLabel.text = "lost: $%s / $%s" % [value, Global.lost_revenue_limit]
	progressbar.value = value
