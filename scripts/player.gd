extends CharacterBody2D

const ANGLE_SPEED := 90.0 # How fast the aim rotates (degrees per second)
const LAUNCH_SPEED := 450.0
const PREVIEW_STEPS := 40

@onready var parabola: Line2D = $Parabola2D


var Gravity = 900.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

var aim_angle = 45.0

func get_launch_velocity() -> Vector2:
	return Vector2.from_angle(deg_to_rad(-aim_angle)) * LAUNCH_SPEED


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
	#var direction = Input.get_axis("ui_left", "ui_right")
	#velocity.x = direction * speed
	var angle_input := Input.get_axis("aim_right", "aim_left")
	aim_angle += angle_input * ANGLE_SPEED * delta
	aim_angle = clampf(aim_angle, 0.0, 180.0)
	update_trajectory(delta)

	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
