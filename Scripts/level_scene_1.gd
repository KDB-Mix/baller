extends Node2D

@onready var crank: CrankScene = $Crank
@onready var tutorial_move: RichTextLabel = $"Tutorials/Tutorial move"
@onready var tutorial_jump: RichTextLabel = $"Tutorials/Tutorial jump"
@onready var tutorial_crank_up: RichTextLabel = $"Tutorials/Tutorial crank up"
@onready var switchable_tiles_1: TileMapLayer = $"switchable tiles 1"
@onready var camera_2d: Camera2D = $Player/Camera2D
@onready var tutorial_crank_down: RichTextLabel = $"Tutorials/Tutorial crank down"

var next_level: PackedScene = load("res://Scenes/level_scene_2.tscn")

func _ready() -> void:
	lens_open()
	GlobalValues.checkpoint_pos = Vector2(163, 234)
	GlobalValues.input_device_changed.connect(_on_input_device_changed)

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

func _on_input_device_changed(type: GlobalValues.InputType):
	var icon_path_move = "res://Sprites/AD icon.png"
	var icon_jump = "Space"
	var crank_up = "mouse wheel up"
	var crank_down = "mouse wheel down"
	if type != GlobalValues.InputType.KEYBOARD_MOUSE:
		icon_path_move = "res://Sprites/Analog icon left.png"
		crank_up = "Rb"
		crank_down = "Lb"
		match type:
			GlobalValues.InputType.XBOX:
				icon_jump = "[img]res://Sprites/icon A.png[/img]"
			GlobalValues.InputType.PLAYSTATION:
				icon_jump = "[img]res://Sprites/icon x.png[/img]"
			GlobalValues.InputType.NINTENDO:
				icon_jump = "[img]res://Sprites/icon B.png[/img]"
			_:
				icon_jump = "[img]res://Sprites/icon A.png[/img]"
		
	tutorial_move.text = "Hello! Use [img]"+icon_path_move+"[/img] to move"
	tutorial_jump.text = "Press "+icon_jump+" to jump"
	tutorial_crank_up.text = "Press "+crank_up+" to jump higher\nYou can see the crank in the top left corner"
	tutorial_crank_down.text = "Crank down with "+crank_down
	
func button_pressed(button_id: String):
	if button_id == "tutorial_1":
		switchable_tiles_1.enabled = true
		camera_2d.limit_bottom = -128
		GlobalValues.checkpoint_pos = Vector2(2740, -220)


func _on_win_body_entered(body: Node2D) -> void:
	if body is Player:
		var lens_tween_close: Tween = create_tween()
		lens_tween_close.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 0, .5)
		AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0)
		await get_tree().create_timer(.5).timeout
		get_tree().change_scene_to_packed(next_level)

func lens_open():
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 0)
	await get_tree().create_timer(.5).timeout
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 100)
	var lens_tween_open: Tween = create_tween()
	lens_tween_open.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 1, .5)
