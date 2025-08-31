extends Node

const dock = preload("res://scenes/dock.tscn")

func _on_play_pressed() -> void:
	get_tree().change_scene_to_packed(dock)
