extends PanelContainer
class_name TowerUpgrader

@onready var name_label:Label = $VBox/TowerNameLabel
@onready var next_upgrade_label:Label = $VBox/NextUpgradeLabel
@onready var upgrade_info_label:Label = $VBox/UpgradeInfoLabel
@onready var total_charged_label:Label = $VBox/TotalChargedLabel
@onready var upgrade_name_label:Label = $VBox/UpgradeNameLabel
@onready var upgrade_btn:Button = $VBox/UpgradeButton

var tower:Tower
var upgrade:TowerUpgradeData
var master:TowerLibMaster

func _ready() -> void:
	set_process(false)

func show_panel(_tower: Tower) -> void:
	if tower:
		tower.selected -= 1
		if tower.tree_exiting.is_connected(close):
			tower.tree_exiting.disconnect(close)
	tower = _tower
	tower.selected += 1
	if !tower.tree_exiting.is_connected(close):
		tower.tree_exiting.connect(close)

	name_label.text = tower.id
	master = Global.tower_lib.lib.get(tower.id)

	load_next_upgrade()
	refresh_display()

	set_process(true)
	show()

func close() -> void:
	if tower:
		if tower.tree_exiting.is_connected(close):
			tower.tree_exiting.disconnect(close)
		tower.selected -= 1
	set_process(false)
	tower = null
	hide()

func _process(_delta: float) -> void:
	total_charged_label.text = "Total charged: $%s" % tower.total_charged
	#

func load_next_upgrade():
	if tower.upgrade_level < tower.max_upgrade_level:
		upgrade = master.upgrades[tower.upgrade_level]
	else:
		upgrade = null

func refresh_display() -> void:
	if upgrade:
		upgrade_info_label.text = upgrade.desc
		upgrade_name_label.text = "%s (%d/%d)" % [upgrade.name, tower.upgrade_level, tower.max_upgrade_level]
		upgrade_name_label.show()
		upgrade_btn.disabled = false
		upgrade_btn.text = "Upgrade: $%s" % upgrade.cost
	else:
		upgrade_info_label.text = "Max upgraded"
		upgrade_name_label.hide()
		upgrade_btn.text = "Max"
		upgrade_btn.disabled = true

func _on_sell_button_pressed() -> void:
	pass

func _on_upgrade_button_pressed() -> void:
	if !tower: return
	if Global.cash >= upgrade.cost:
		Global.cash -= upgrade.cost
		tower.upgrade()
		load_next_upgrade()
		refresh_display()
