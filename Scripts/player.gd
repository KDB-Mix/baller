extends RigidBody2D

const JUMP_VELOCITY: float = -300
const TORQUE: float = 5000

var direction: Vector2

var is_on_floor: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left", "right", "up", "down")
	constant_torque = TORQUE*direction.x

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		if is_on_floor:
			linear_velocity.y = JUMP_VELOCITY


#to see if in floor
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	is_on_floor = false
	for i in state.get_contact_count():
		var angle := state.get_contact_local_normal(i).angle_to(Vector2.UP)
		if abs(angle) < 1:
			is_on_floor = true
			break
