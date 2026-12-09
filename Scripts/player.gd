class_name Player
extends RigidBody2D

const JUMP_VELOCITY: float = -300
const TORQUE: float = 5000
@onready var camera_2d: Camera2D = $Camera2D
@onready var jump: AudioStreamPlayer2D = $Jump
@onready var jump_11: AudioStreamPlayer2D = $Jump11
@onready var land: AudioStreamPlayer2D = $Land

var direction: Vector2

var is_on_floor: bool
var was_on_floor: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	if !was_on_floor and is_on_floor:
		land.play()
		if AudioServer.get_bus_volume_linear(AudioServer.get_bus_index("Master")) != 0:
			Input.start_joy_vibration(GlobalValues.current_controller_id, .5, .2, .1)
	direction = Input.get_vector("left", "right", "up", "down")
	constant_torque = TORQUE*direction.x
	was_on_floor = is_on_floor

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if is_on_floor:
			linear_velocity.y = JUMP_VELOCITY * GlobalValues._jump_mult
			if GlobalValues.crank_level == 11:
				jump_11.play()
			else:
				jump.play() 


#to see if in floor
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	is_on_floor = false
	for i in state.get_contact_count():
		var angle := state.get_contact_local_normal(i).angle_to(Vector2.UP)
		if abs(angle) < 1:
			is_on_floor = true
			break

func death():
	linear_velocity = Vector2.ZERO
	constant_torque = 0
	global_position = GlobalValues.checkpoint_pos

func button_pressed(button_id: String):
	get_parent().button_pressed(button_id)
	if button_id == "checkpoint_1-2":
		GlobalValues.checkpoint_pos = global_position
		camera_2d.limit_bottom = 16
