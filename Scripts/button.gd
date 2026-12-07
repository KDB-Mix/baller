extends Area2D

@export var button_id: String
@onready var color_rect: ColorRect = $ColorRect

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("button_pressed"):
		body.button_pressed(button_id)
		color_rect.size.y = 1
