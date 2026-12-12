extends Node2D

signal arrived # the cube had reached me!

@export var bob_amount := 6.0 # how far it floats, in pixels, above and below its home
@export var bob_speed := 3.0 # how fast it bobs (bigger = quicker)

const SPIN_SPEED := 8.0 # radians per second (about 1.3 turns per second)

var _time := 0.0 # a stopwatch: real seconds since this node appeared
var _base_y := 0.0 # the resting height we bob around
var _player: Player # store and remember when the player enters Pull Zone
var _arrived := false # has the player arrived yet?
var _spin_speed := 0.0
var active := false

func set_active(value: bool) -> void:
	active = value
	modulate.a = 1.0 if active else 0.35 # dim while locked, bright when open
	if active:
		# if the cube is already inside the pull zone, body_entered won't fire again
		for body in $"Pull Zone".get_overlapping_bodies():
			_on_body_entered(body)

func _ready() -> void:
	$"Pull Zone".body_entered.connect(_on_body_entered)
	
	# Rember where I was placed in the editor, Before the bobbing starts moving me
	_base_y = position.y

# fires once when a body enters my circle
func _on_body_entered(body):
	if body is Player and active:
		_player = body
		_player.locked = true # tell the cube: stop your own physics. I'm steering now
		


func _process(delta: float) -> void:
	_time += delta # delta = seconds since  the last frame, so this adds up to real time
	# cos() swings smoothly between -1 and +1.
	# Times bob_amount it becomes -6..+6 pixels. Add it to the home height.
	position.y = _base_y + cos(_time * bob_speed) * bob_amount
	
	if _player and not _arrived: # does the player exist?
		# smoothly move the player to the goals position.
		_player.global_position = lerp(_player.global_position, global_position, 0.1)
		
		# if the distance between player and goal is less than 2px treat them as "arrived"
		if _player.global_position.distance_to(global_position) < 2:
			_arrived = true
			_player.global_position = global_position
			$Burst.restart()
			arrived.emit()
			
		# glue the player to the goal as soon as it arrives
		if _player and _arrived:
			_player.global_position = global_position
			
	# spin the cube for as long as the goal has hold of it
	if _player:
		_player.rotation += SPIN_SPEED * delta
		
