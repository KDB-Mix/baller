extends Node

var crank_level: int = 1
var _gravity_mult: float = 1

func _process(delta: float) -> void:
	_gravity_mult = .2 * crank_level
