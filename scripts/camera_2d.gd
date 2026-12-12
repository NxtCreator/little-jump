extends Camera2D

@export var target: Node2D
@export var follow_speed := 6.0
@export var world_bounds := Rect2(0, -540, 1152, 648) # x, y, width, height of the level

func set_bounds(rect: Rect2i) -> void:
	world_bounds = rect
	limit_left = rect.position.x
	limit_top = rect.position.y
	limit_right = rect.end.x
	limit_bottom = rect.end.y

func _ready() -> void:
	limit_left = world_bounds.position.x
	limit_top = world_bounds.position.y
	limit_right = world_bounds.end.x
	limit_bottom = world_bounds.end.y
	if target:
		global_position = target.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if target:
		var t := 1.0 - exp(-follow_speed * delta)
		global_position = global_position.lerp(target.global_position, t)
