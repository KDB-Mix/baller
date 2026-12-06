extends Node2D

@onready var crank: CanvasLayer = $Crank

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("crank up"):
		GlobalValues.crank_level+=1
		crank.crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
	if event.is_action_pressed("crank down"):
		GlobalValues.crank_level-=1
		crank.crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
