extends Area2D

signal collected # "I was picked up", the level listens for this

@export var bob_amount := 4.0
@export var bob_speed := 4.0

var _time := randf() * TAU
var _base_y := 0.0

func _ready() -> void:
	add_to_group("coins") # lets the level find every coin without hard-wiring them
	_base_y = position.y
	body_entered.connect(_on_body_entered)
	
func _process(delta: float) -> void:
	_time += delta
	position.y  = _base_y + sin(_time * bob_speed) * bob_amount
	
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		collected.emit() # announce first...
		queue_free() # ...then remove myself at the end of this frame
	
