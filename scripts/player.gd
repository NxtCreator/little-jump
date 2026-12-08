extends CharacterBody2D

const MAX_JUMP_SPEED := 600.0 # launch speed at full power (pixels per second)
const ANGLE_SPEED := 90.0 # how fast the aim rotates (degrees per second)
const POWER_SPEED:= 0.6


var aim_angle := 45.0  # degrees: 0 = right, 90 = straight up, 180 = left
var aim_power := 0.5 # 0.0 to 1.0, a fraction of max power

var gravity = 900.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

func _ready() -> void:
	initial_position = global_position
	
func respawn() -> void:
	global_position = initial_position
	velocity = Vector2.ZERO
	
func get_launch_velocity() -> Vector2:
	var direction := Vector2.from_angle(deg_to_rad(-aim_angle))
	return direction * aim_power * MAX_JUMP_SPEED


func _physics_process(delta: float) -> void:
	# Apply gravity to the Y velovity
	velocity.y += gravity * delta
	
	# Stop horizontal movement when you land
	if is_on_floor():
		velocity.x = 0.0
		
	# Check if the Spacebar is pressed
	if Input.is_action_just_pressed("jump") && is_on_floor():
		velocity = get_launch_velocity()
		
	# read inputs
	var angle_input := Input.get_axis("aim_right", "aim_left")
	var power_input := Input.get_axis("aim_down", "aim_up")
	
	aim_angle += angle_input * ANGLE_SPEED * delta
	aim_power += power_input * POWER_SPEED * delta
	
	aim_angle = clampf(aim_angle, 0.0, 180.0)
	aim_power = clampf(aim_power, 0.1, 1.0)

	
	print(aim_angle, " ", aim_power)
	
	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
		
	
