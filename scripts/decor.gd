extends Node2D

const BLOCK :=  92.0 # pixels per block

@export var level_width_blocks := 12 # how wide a level is, in blocks
@export var mountain_count := 6
@export var mountain_color := Color("#696b7c")
@export var sky_color := Color('#1e1e26')

func _ready() -> void:
	RenderingServer.set_default_clear_color(sky_color)
	z_index = -10 # draw behind everything else in the level
	for i in mountain_count:
		var x := randf_range(1.0, level_width_blocks) * BLOCK
		var y := randf_range(0.0, 2.0) * BLOCK # down is +y, so this sits 0-2 blocks below the line
		_add_mountain(Vector2(x, y))
		
func _add_mountain(pos: Vector2) -> void:
	# a 4x4 block square rotated 25 degrees is a diamond
	# whose half-diagonal is 2 * sqrt(2) blocks
	var half := 2.0 * sqrt(2.0) * BLOCK
	var shape := Polygon2D.new()
	shape.polygon = PackedVector2Array([
		Vector2(0, -half), Vector2(half, 0), Vector2(0, half), Vector2(-half, 0)
	])
	shape.color = mountain_color
	shape.position = pos
	add_child(shape)
