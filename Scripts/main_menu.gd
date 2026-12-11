extends CanvasLayer

var first_level: PackedScene = load("res://Scenes/level_scene_1.tscn")
@onready var click: AudioStreamPlayer2D = $click
@onready var button: Button = $MarginContainer/VBoxContainer/CenterContainer/Button

func _ready() -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Master"), 100)
	var lens_tween_open: Tween = create_tween()
	lens_tween_open.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 1, .5)

func _on_button_pressed() -> void:
	click.play()
	button.disabled = true
	var lens_tween_close: Tween = create_tween()
	lens_tween_close.tween_property(Lens.lens_rect, "shader_parameter/lens_size", 0, .5)
	await get_tree().create_timer(.5).timeout
	get_tree().change_scene_to_packed(first_level)
