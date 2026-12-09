extends Node

var crank_level: int = 1
var _jump_mult: float = 1

var checkpoint_pos: Vector2 = Vector2(163, 234)

const PS_CONTROLLER_NAMES: Array[String] = [
	"playstation",
	"sony",
	"dualshock",
	"dualsense",
	"dualsense wireless controller",
	"dualsense edge",
	"ps3 controller",
	"ps4 controller",
	"ps5 controller",
	"wireless controller",
	"sixaxis",
	"access controller for ps5",
]

const XBOX_CONTROLLER_NAMES: Array[String] = [
	"xbox",
	"x-box",
	"xinput",
	"microsoft",
	"xbox 360 controller",
	"xbox one controller",
	"xbox one elite 2 controller",
	"xbox series x controller",
	"xbox wireless controller",
	"xbox adaptive controller",
	"xbox 360 wireless receiver",
]

const NINTENDO_CONTROLLER_NAMES: Array[String] = [
	"nintendo",
	"nintendo switch pro controller",
	"switch",
	"pro controller",
	"joy-con",
	"joy-con (l)",
	"joy-con (r)",
	"joycon",
	"charging grip",
	"hori wireless switch pad",
]

signal input_device_changed(type: InputType)

enum InputType {KEYBOARD_MOUSE, XBOX, PLAYSTATION, NINTENDO, GENERIC_PAD}
var _current_device = InputType.KEYBOARD_MOUSE
var current_controller_id: int

func _process(delta: float) -> void:
	if crank_level == 11:
		_jump_mult = 4
	else:
		_jump_mult = .2 * crank_level + .8


func _input(event: InputEvent) -> void:
	var new_type = _current_device
	
	if event is InputEventKey or event is InputEventMouseButton or (event is InputEventMouseMotion and event.relative.length() > 2):
		new_type = InputType.KEYBOARD_MOUSE
		current_controller_id = -1
	elif event is InputEventJoypadButton or (event is InputEventJoypadMotion and absf(event.axis_value) > .3):
		new_type = _get_joypad_type(event.device)
		current_controller_id = event.device
	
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
