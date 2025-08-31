extends Control

class_name Choice

enum Type{Right, Left}

func _ready() -> void:
	SignalBus.make_choice.connect(_on_make_choice)
	visible = false

func _on_make_choice(type: Type):
	$Right.visible = false
	visible = true
	match(type):
		Type.Right:
			$Right.visible = true

func _on_right_pressed() -> void:
	SignalBus.pivoted.emit()
	visible = false


func _on_keep_pressed() -> void:
	visible = false
