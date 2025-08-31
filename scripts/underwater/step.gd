extends Sprite2D

class_name Step

enum Type {Empty, Branch, Treasure}
	
var is_visited: bool = false
var type: Type = Type.Empty

var depth: int = 0
var ahead: Step = null
var branch: Step = null
var behind: Step = null
