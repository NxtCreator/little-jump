extends CharacterBody2D

const ANGLE_SPEED := 90.0 # How fast the aim rotates (degrees per second)


var Gravity = 900.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

var aim_angle = 45.0

func _ready() -> void:
	initial_position = global_position
	
func respawn() -> void:
	global_position = initial_position
	velocity = Vector2.ZERO


func _physics_process(delta: float) -> void:
	# 1. Apply gravity to the Y velovity
	velocity.y += Gravity * delta
	# 2. Check if the Spacebar is pressed
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_speed
	
	# read input and set direction
	#var direction = Input.get_axis("ui_left", "ui_right")
	#velocity.x = direction * speed
	var angle_input := Input.get_axis("aim_right", "aim_left")
	aim_angle += angle_input * ANGLE_SPEED * delta
	aim_angle = clampf(aim_angle, 0.0, 180.0)
	print(aim_angle)
	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
