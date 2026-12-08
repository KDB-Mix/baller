extends CanvasLayer

var first_level: PackedScene = load("res://Scenes/level_scene_1.tscn")

func _on_button_button_down() -> void:
	get_tree().change_scene_to_packed(first_level)
