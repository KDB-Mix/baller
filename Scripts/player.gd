class_name Player
extends RigidBody2D

const JUMP_VELOCITY: float = -300
const TORQUE: float = 5000

var direction: Vector2

var is_on_floor: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	constant_torque = TORQUE*direction.x

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if is_on_floor:
			linear_velocity.y = JUMP_VELOCITY * GlobalValues._jump_mult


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
	if button_id == "tutorial_1":
		get_parent().button_pressed(button_id)
