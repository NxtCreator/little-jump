extends Camera2D

@export var target: Node2D
@export var follow_speed := 6.0


func _ready() -> void:
	if target:
		global_position = target.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if target:
		var t := 1.0 - exp(-follow_speed * delta)
		global_position = global_position.lerp(target.global_position, t)
