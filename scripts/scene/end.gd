extends Control

func _ready() -> void:
	if Stats.banked >= 10000:
		$Label.text = "The OBJECTIVE has been reached!"
	else:
		$Label.text = "All HOPE is lost.\nUntil next time."

func _on_exit_pressed() -> void:
	get_tree().quit()
