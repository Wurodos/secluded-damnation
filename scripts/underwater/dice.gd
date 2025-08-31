extends Node

@onready var dice: Array[TextureButton] = [$Die1, $Die2, $Die3]

var rerolls: int = 0

func _ready() -> void:
	SignalBus.finished_moving.connect(_on_finished_moving)
	SignalBus.new_day.connect(_on_new_day)
	for die in dice:
		die.disabled = true
		die.self_modulate = Color.DIM_GRAY

func _on_new_day() -> void:
	rerolls = Stats.rerolls
	$Reroll.text = "Reroll (%d left)" % rerolls 

func _on_roll_pressed(is_reroll: bool = false) -> void:
	if is_reroll: 
		rerolls -= 1
		$Reroll.text = "Reroll (%d left)" % rerolls 
	
	$Roll.disabled = true
	$Reroll.disabled = rerolls == 0
	
	for die in dice:
		die.disabled = false
		die.self_modulate = Color.WHITE
		var rolled = randi_range(1, 6)
		die.texture_normal = Gallery.dice[rolled]
		
		for connection in die.pressed.get_connections():
			die.pressed.disconnect(connection["callable"])
		
		die.pressed.connect(func(): _pick(rolled))

func _on_finished_moving() -> void:
	$Roll.disabled = false

func _pick(number: int):
	for die in dice:
		die.disabled = true
		die.self_modulate = Color.DIM_GRAY
	$Reroll.disabled = true
	SignalBus.die_picked.emit(number)
