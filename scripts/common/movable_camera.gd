extends Node2D

@export var limiter: Node2D

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			if limiter.global_position.x > 0:
				position.x = clamp(position.x - event.screen_relative.x * 1.5, 0, limiter.global_position.x)
			else:
				position.x = clamp(position.x - event.screen_relative.x * 1.5, limiter.global_position.x, 0)
			position.y = min(position.y - event.screen_relative.y * 1.5, limiter.global_position.y)
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			position.y -= 30
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			position.y = min(position.y + 30, limiter.global_position.y)
