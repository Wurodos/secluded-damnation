extends Node2D

@onready var submarine: Sprite2D = $World/Submarine
@onready var map: Map = $World/Map

var oxygen: int = 75

func _ready() -> void:
	$Camera2D.make_current()
	SignalBus.die_picked.connect(_move_submarine)
	SignalBus.change_oxygen.connect(_on_change_oxygen)
	
	_on_change_oxygen(0)

func toggle_visible(active: bool) -> void:
	visible = active
	$GUI.visible = active
	$Background.visible = active

func _on_change_oxygen(delta: int):
	oxygen = max(oxygen + delta, 0)
	$GUI/UI/OxygenCounter/Label.text = str(oxygen)
	
	if oxygen == 0:
		SignalBus.back_to_dock.emit(0)

func _move_submarine(spaces: int):
	for step : Step in map.path:
		var tween = get_tree().create_tween()
		tween.tween_property(submarine, "position", step.position, 0.5)\
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_OUT)
		await get_tree().create_timer(1).timeout
	SignalBus.finished_moving.emit()
	


func _on_direction_toggle_pressed() -> void:
	if map.direction != Map.Direction.Back:
		map.direction = Map.Direction.Back
		$GUI/UI/DirectionToggle.text = "Going: BACK"
	else: 
		map.direction = Map.Direction.Forward
		$GUI/UI/DirectionToggle.text = "Going: DOWN"
	
func reset_direction() -> void:
	map.direction = Map.Direction.Forward
	$GUI/UI/DirectionToggle.text = "Going: DOWN"
	$GUI/UI/DirectionToggle.button_pressed = false
	$World/Map.get_out = false
