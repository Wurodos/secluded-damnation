extends Node

class_name Map

@export var min_branch_dist: int = 0
@export var max_branch_dist: int = 0

@export var min_depth: int = 0
@export var max_depth: int = 0

enum Direction {Forward, Back, Branch}

const step_prefab = preload("res://prefabs/step.tscn")

var path: Array[Step] = []
var current: Step
var branches_deep: int = 0
var get_out: bool = false

var direction : Direction = Direction.Forward

func _ready() -> void:
	SignalBus.finished_moving.connect(_on_finished_moving)
	SignalBus.die_picked.connect(_generate_path)
	SignalBus.pivoted.connect(func(): direction = Direction.Branch)
	
	_create_map()

func _create_map():
	var prev: Step = null
	var branch_dist: int = randi_range(min_branch_dist, max_branch_dist)
	
	for i in range(200):
		var step: Step = step_prefab.instantiate()
		step.depth = i
		if prev: 
			step.behind = prev
			prev.ahead = step
		else: current = step
		prev = step
		add_child(step)
		step.position.y = 150 * i
		
		if branch_dist == 0:
			step.type = Step.Type.Branch
			step.texture = Gallery.branch_node
			var prev_br : Step = step
			var horizontal_step = -150 + 300*randi_range(0,1)
			for j in range(randi_range(min_depth, max_depth)):
				var branch: Step = step_prefab.instantiate()
				if prev_br == step:
					prev_br.branch = branch
				else: prev_br.ahead = branch
				branch.behind = prev_br
				add_child(branch)
				branch.position.x = horizontal_step * (j+1)
				branch.position.y = 150 * (j+i)
				branch.depth = j+i
				
				prev_br = branch
			prev_br.type = Step.Type.Treasure
			prev_br.texture = Gallery.treasure_node
			branch_dist = randi_range(min_branch_dist, max_branch_dist)
		else: branch_dist -= 1

func _generate_path(number: int):
	var oxygen_lost = 0
	match number:
		1: oxygen_lost = 1
		2: oxygen_lost = 1
		3: oxygen_lost = 2
		4: oxygen_lost = 2
		5: oxygen_lost = 4
		6: oxygen_lost = 4
	SignalBus.change_oxygen.emit(-oxygen_lost)
	
	path = []
	match(direction):
		Direction.Forward:
			for i in range(number):
				if not current.ahead: break
					
				path.append(current.ahead)
				current = current.ahead
		Direction.Back:
			for i in range(number):
				if not current.behind: 
					get_out = true
					break
				
				path.append(current.behind)
				current = current.behind
				if current.type == Step.Type.Branch and branches_deep > 0:
					branches_deep -= 1
		Direction.Branch:
			number -= 1
			branches_deep += 1
			path.append(current.branch)
			current = current.branch
			direction = Direction.Forward
			for i in range(number):
				if not current.ahead: break
				path.append(current.ahead)
				current = current.ahead

func _on_finished_moving() -> void:
	
	if current.branch:
		SignalBus.make_choice.emit(Choice.Type.Right)
	
	if get_out:
		SignalBus.back_to_dock.emit(Stats.money)
		return
	
	if current.is_visited:
		SignalBus.change_oxygen.emit(-5)
	else:
		current.is_visited = true
		current.texture = Gallery.used_node
		if current.type == Step.Type.Treasure:
			SignalBus.change_money.emit(floor(+50 * randi_range(1,5) * branches_deep * (current.depth / 20.)))
		else:
			SignalBus.change_money.emit(floor(+5 * randi_range(1,5) * branches_deep * (current.depth / 20.)))
	
	
	


	
	
