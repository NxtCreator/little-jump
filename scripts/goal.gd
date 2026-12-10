extends Node2D

@export var bob_amount := 6.0 # how far it floats, in pixels, above and below its home
@export var bob_speed := 3.0 # how fast it bobs (bigger = quicker)

var _time := 0.0 # a stopwatch: real seconds since this node appeared
var _base_y := 0.0 # the resting height we bob around

func _ready() -> void:
	# Rember where I was placed in the editor, Before the bobbing starts moving me
	_base_y = position.y

func _process(delta: float) -> void:
	_time += delta # delta = seconds since  the last frame, so this adds up to real time
	# cos() swings smoothly between -1 and +1.
	# Times bob_amount it becomes -6..+6 pixels. Add it to the home height.
	position.y = _base_y + cos(_time * bob_speed) * bob_amount
