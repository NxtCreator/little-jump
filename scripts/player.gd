extends CharacterBody2D


class_name Player

const MAX_AIM := Vector2(276.0, 552.0) # 3 and 6 block/s in pixels/s
const PREVIEW_STEPS := 40
const MAX_LAUNCH_SPEED := 450.0 # the arrow's max length (pixels per second)
const AIM_SPEED := 300.0 # how fast the arrow grows while a key is held
const DOT_EVERY := 2 # draw a dot on every 2nd point
const DOT_RADIUS := 2.0
var preview_points := PackedVector2Array()



var Gravity = 902.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

var locked := false # true while the goal is pulling us in

var aim := Vector2(200.0, -200.0) # launch arrow: x = sideways, y = up is negative

func get_launch_velocity() -> Vector2:
	return aim


func update_trajectory(delta: float) -> void:
	preview_points.clear()
	var pos := Vector2.ZERO
	var vel := get_launch_velocity()
	for i in PREVIEW_STEPS:
		vel.y += Gravity * delta
		pos += vel * delta
		preview_points.append(pos)
	queue_redraw()
	
func _draw() -> void:
	for i in range(0, preview_points.size(), DOT_EVERY):
		draw_circle(preview_points[i], DOT_RADIUS, Color.WHITE)

func _ready() -> void:
	initial_position = global_position
	
func respawn() -> void:
	global_position = initial_position
	velocity = Vector2.ZERO


func _physics_process(delta: float) -> void:
	# first lines of _physics_process
	if locked:
		velocity = Vector2.ZERO
		if not preview_points.is_empty(): # redraw once, not every frame
			preview_points.clear()
			queue_redraw()
		return # skip aiming, gravity and jumping while something else steers
		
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
	aim.x = clampf(aim.x, -MAX_AIM.x, MAX_AIM.x)
	aim.y = clampf(aim.y, -MAX_AIM.y, -20.0) # always at least a little upward
	update_trajectory(delta)

	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
