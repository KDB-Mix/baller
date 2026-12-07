extends Node

var crank_level: int = 1
var _jump_mult: float = 1

var checkpoint_pos: Vector2 = Vector2(196, 175)

const PS_CONTROLLER_NAMES := [
	"playstation",
	"sony",
	"dualshock",
	"dualsense",
	"wireless controller",
	"sixaxis",
]
const XBOX_CONTROLLER_NAMES := [
	"xbox",
	"x-box",
	"xinput",
	"microsoft",
	"xbox 360 controller",
	"xbox one controller",
	"xbox wireless controller",
	"xbox adaptive controller",
	"xbox 360 wireless receiver",
]
const NINTENDO_CONTROLLER_NAMES := [
	"nintendo",
	"switch",
	"pro controller",
	"joy-con",
	"joycon",
	"charging grip",
]

signal input_device_changed(type: InputType)

enum InputType {KEYBOARD_MOUSE, XBOX, PLAYSTATION, NINTENDO, GENERIC_PAD}
var _current_device = InputType.KEYBOARD_MOUSE

func _process(delta: float) -> void:
	if crank_level == 11:
		_jump_mult = 4
	else:
		_jump_mult = .2 * crank_level + .8


func _input(event: InputEvent) -> void:
	var new_type = _current_device
	
	if event is InputEventKey or event is InputEventMouseButton or (event is InputEventMouseMotion and event.relative.length() > 2):
		new_type = InputType.KEYBOARD_MOUSE
	elif event is InputEventJoypadButton or (event is InputEventJoypadMotion and event.axis_value > .3):
		new_type = _get_joypad_type(event.device)
	
	if new_type != _current_device:
		_current_device = new_type
		input_device_changed.emit(new_type)

func _get_joypad_type(device: int) -> InputType:
	var name := Input.get_joy_name(device).to_lower()
	if name in XBOX_CONTROLLER_NAMES:
		return InputType.XBOX
	elif name in PS_CONTROLLER_NAMES:
		return InputType.PLAYSTATION
	elif name in NINTENDO_CONTROLLER_NAMES:
		return InputType.NINTENDO
	return InputType.GENERIC_PAD
