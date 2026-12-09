extends Node2D

@onready var crank: CrankScene = $Crank
@onready var camera_2d: Camera2D = $Player/Camera2D
@onready var togglable_block_1: TileMapLayer = $"togglable block 1"
@onready var togglable_block_2: TileMapLayer = $"togglable block 2"
var next_level: PackedScene = load("res://Scenes/main_menu.tscn")

func _ready() -> void:
	lens_open()
	GlobalValues.checkpoint_pos = Vector2(182, 220)
	crank.crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("crank up"):
		if GlobalValues.crank_level == 10:
			crank.crank_11.play()
		else:
			crank.crank_switch.play()
		GlobalValues.crank_level+=1
		GlobalValues.crank_level = clamp(GlobalValues.crank_level, 1, 11)
		crank.crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
	if event.is_action_pressed("crank down"):
		if GlobalValues.crank_level == 11:
			crank.crank_11_off.play()
		else:
			crank.crank_switch.play()
		GlobalValues.crank_level-=1
		GlobalValues.crank_level = clamp(GlobalValues.crank_level, 1, 11)
		crank.crank_sprite.rotation = deg_to_rad(30*(GlobalValues.crank_level-1))
	
func button_pressed(button_id: String):
	if button_id == "toggle block 1":
		togglable_block_1.enabled = true
		camera_2d.limit_bottom = -520
		camera_2d.limit_left = 2300
		camera_2d.limit_right = 10000000
		GlobalValues.checkpoint_pos = Vector2(2740, -740)
	if button_id == "checkpoint_1-2":
		togglable_block_2.enabled = true


func _on_win_body_entered(body: Node2D) -> void:
	if body is Player:
		var lens_tween_close: Tween = create_tween()
		lens_tween_close.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 0, .5)
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0)
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_packed(next_level)

func lens_open():
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0)
	await get_tree().create_timer(.5).timeout
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 100)
	var lens_tween_open: Tween = create_tween()
	lens_tween_open.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 1, .5)
