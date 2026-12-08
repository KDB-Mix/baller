class_name CrankScene
extends CanvasLayer

@onready var crank_sprite: Sprite2D = $"MarginContainer/TextureRect/crank sprite"
@onready var crank_switch: AudioStreamPlayer2D = $"MarginContainer/crank switch"
@onready var crank_11: AudioStreamPlayer2D = $"MarginContainer/crank 11"
@onready var crank_11_off: AudioStreamPlayer2D = $"MarginContainer/crank 11 off"
@onready var crank_animations: AnimationPlayer = $"MarginContainer/TextureRect/crank sprite/crank animations"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalValues.crank_level == 11:
		if crank_animations.current_animation != "Shake":
			crank_animations.play("Shake")
	else:
		crank_animations.play("Normal")
