extends Node

var day: int = 1
var oxygen_upgrade_price : int = 50
var reroll_upgrade_price : int = 50

const dock_track : AudioStream = preload("res://audio/Drumbeat.wav")
const underwater_track : AudioStream = preload("res://audio/Deepened.mp3")

func _ready() -> void:
	$Underwater.toggle_visible(false)
	
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.stream = dock_track
	$AudioStreamPlayer.play()
	
	SignalBus.change_money.connect(_on_money_changed)
	SignalBus.back_to_dock.connect(_on_back_to_dock)
	_on_money_changed(0)
	
	$DockLayer/UpgradeOxygen.text = "+15 Oxygen\n(%d)" % oxygen_upgrade_price
	$DockLayer/UpgradeReroll.text = "+1 Reroll\n(%d)" % reroll_upgrade_price

func _on_back_to_dock(collected: int):
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.stream = dock_track
	$AudioStreamPlayer.play()
	
	
	$Underwater.toggle_visible(false)
	Stats.banked += collected
	Stats.money = 0
	day += 1
	if day > 7 or Stats.banked >= 10000:
		get_tree().change_scene_to_file("res://scenes/end.tscn")
	$DockLayer/DayCount.text = "Day " + str(day) + "/7"
	$DockLayer.visible = true
	$MoneyGUI/MoneyCounter/Label.text = str(Stats.banked)
	
	$DockLayer/UpgradeOxygen.disabled = Stats.banked < oxygen_upgrade_price
	$DockLayer/UpgradeReroll.disabled = Stats.banked < reroll_upgrade_price
	

func _on_money_changed(delta: int):
	Stats.money += delta
	$MoneyGUI/MoneyCounter/Label.text = str(Stats.money)


func _on_dive_pressed() -> void:
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.stream = underwater_track
	$AudioStreamPlayer.play()
	
	$Underwater.toggle_visible(true)
	$Underwater.oxygen = Stats.oxygen
	$Underwater.reset_direction()
	
	SignalBus.change_oxygen.emit(0)
	$MoneyGUI/MoneyCounter/Label.text = str(Stats.money)
	$DockLayer.visible = false
	
	SignalBus.new_day.emit()


func _on_upgrade_oxygen_pressed() -> void:
	Stats.banked -= oxygen_upgrade_price
	$MoneyGUI/MoneyCounter/Label.text = str(Stats.banked)
	
	
	oxygen_upgrade_price += 50
	$DockLayer/UpgradeOxygen.text = "+25 Oxygen\n(%d)" % oxygen_upgrade_price
	Stats.oxygen += 25
	
	
	$DockLayer/UpgradeOxygen.disabled = Stats.banked < oxygen_upgrade_price
	$DockLayer/UpgradeReroll.disabled = Stats.banked < reroll_upgrade_price


func _on_upgrade_reroll_pressed() -> void:
	Stats.banked -= reroll_upgrade_price
	$MoneyGUI/MoneyCounter/Label.text = str(Stats.banked)
	
	reroll_upgrade_price += 50
	$DockLayer/UpgradeReroll.text = "+1 Reroll\n(%d)" % reroll_upgrade_price
	Stats.rerolls += 1
	
	$DockLayer/UpgradeOxygen.disabled = Stats.banked < oxygen_upgrade_price
	$DockLayer/UpgradeReroll.disabled = Stats.banked < reroll_upgrade_price
