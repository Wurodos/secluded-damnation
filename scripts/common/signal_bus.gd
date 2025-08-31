extends Node

signal die_picked(number: int)
signal finished_moving
signal make_choice(type: Choice.Type)
signal pivoted

signal change_oxygen(delta: int)
signal change_money(delta: int)

signal back_to_dock(collected: int)
signal new_day
