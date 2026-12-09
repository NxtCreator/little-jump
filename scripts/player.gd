extends CharacterBody2D

const ANGLE_SPEED := 90.0 # How fast the aim rotates (degrees per second)
const LAUNCH_SPEED := 450.0
const PREVIEW_STEPS := 40
const MAX_LAUNCH_SPEED := 450.0 # the arrow's max length (pixels per second)
const AIM_SPEED := 300.0 # how fast the arrow grows while a key is held

@onready var parabola: Line2D = $Parabola2D


var Gravity = 900.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

var aim_angle = 45.0
var aim := Vector2(200.0, -200.0) # launch arrow: x = sideways, y = up is negative

func get_launch_velocity() -> Vector2:
	return aim


func update_trajectory(delta: float) -> void:
	parabola.clear_points()
	var pos := Vector2.ZERO
	var vel := get_launch_velocity()
	for i in PREVIEW_STEPS:
		vel.y += Gravity * delta
		pos += vel * delta
		parabola.add_point(pos)

func _ready() -> void:
	initial_position = global_position
	
func respawn() -> void:
	global_position = initial_position
	velocity = Vector2.ZERO


func _physics_process(delta: float) -> void:
	# 1. Apply gravity to the Y velovity
	velocity.y += Gravity * delta
	
	if is_on_floor():
		velocity.x = 0.0
	
	# 2. Check if the Spacebar is pressed
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity = get_launch_velocity()
	
	# read input and set direction
	var aim_input := Input.get_vector("aim_left", "aim_right", "aim_up", "aim_down")
	aim += aim_input * AIM_SPEED * delta
	aim = aim.limit_length(MAX_LAUNCH_SPEED)
	aim.y = minf(aim.y, -20.0) #never aim downward
	update_trajectory(delta)

	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
