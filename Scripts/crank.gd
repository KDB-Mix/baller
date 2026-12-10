class_name CrankScene
extends CanvasLayer

@onready var crank_sprite: Sprite2D = $"MarginContainer/TextureRect/crank sprite"
@onready var crank_switch: AudioStreamPlayer2D = $"MarginContainer/crank switch"
@onready var crank_11: AudioStreamPlayer2D = $"MarginContainer/crank 11"
@onready var crank_11_off: AudioStreamPlayer2D = $"MarginContainer/crank 11 off"
@onready var crank_animations: AnimationPlayer = $"MarginContainer/TextureRect/crank sprite/crank animations"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GlobalValues.crank_level == 11:
		if crank_animations.current_animation != "Shake":
			crank_animations.play("Shake")
	else:
		crank_animations.play("Normal")
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("crank up"):
		if GlobalValues.crank_level == 10:
			crank_11.play()
			Input.start_joy_vibration(GlobalValues.current_controller_id, 1, .2, .3)
		elif GlobalValues.crank_level < 10:
			crank_switch.play()
		GlobalValues.crank_level+=1
		GlobalValues.crank_level = clamp(GlobalValues.crank_level, 1, 11)
		crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
	if event.is_action_pressed("crank down"):
		if GlobalValues.crank_level == 11:
			crank_11_off.play()
			Input.start_joy_vibration(GlobalValues.current_controller_id, .1, .5, .3)
		elif GlobalValues.crank_level > 1:
			crank_switch.play()
		GlobalValues.crank_level-=1
		GlobalValues.crank_level = clamp(GlobalValues.crank_level, 1, 11)
		crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
