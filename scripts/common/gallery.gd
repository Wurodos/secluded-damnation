extends Node

const dice: Array[Texture2D] = [
	null,
	preload("res://images/1.png"),
	preload("res://images/2.png"),
	preload("res://images/3.png"),
	preload("res://images/4.png"),
	preload("res://images/5.png"),
	preload("res://images/6.png")
]

const used_node: Texture2D = preload("res://images/used_node.png")
const branch_node: Texture2D = preload("res://images/node_branch.png")
const treasure_node: Texture2D  = preload("res://images/node_treasure.png")
