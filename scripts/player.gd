extends CharacterBody2D

var gravity = 900.0
var speed = 100.0
var jump_speed = -400.0
var initial_position: Vector2

func _ready() -> void:
	initial_position = global_position
	
func respawn() -> void:
	global_position = initial_position
	velocity = Vector2.ZERO
	


func _physics_process(delta: float) -> void:
	# Apply gravity to the Y velovity
	velocity.y += gravity * delta
		
	# Check if the Spacebar is pressed
	if Input.is_action_just_pressed("jump") && is_on_floor():
		velocity.y += jump_speed
		
	# make a call to move_and_slide() to handle movement and collison for us
	move_and_slide()
	
	if global_position.y > 500:
		respawn()
		
	
