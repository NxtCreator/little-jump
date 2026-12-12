extends Node2D

const BLOCK :=  92.0 # pixels per block
const CLOUD_SIZES := [Vector2(3.0, 0.5), Vector2(1.625, 0.375)] # in blocks, alternating

@export var level_width_blocks := 12 # how wide a level is, in blocks
@export var mountain_count := 6
@export var mountain_color := Color("#696b7c")
@export var sky_color := Color('#1e1e26')
@export var cloud_count := 6
@export var cloud_color := Color("#424252")
@export var cloud_drift := 0.06 # blocks per second, leftward

var _clouds: Array[Polygon2D] = []

func _ready() -> void:
	RenderingServer.set_default_clear_color(sky_color)
	z_index = -10 # draw behind everything else in the level
	for i in mountain_count:
		var x := randf_range(1.0, level_width_blocks) * BLOCK
		var y := randf_range(0.0, 2.0) * BLOCK # down is +y, so this sits 0-2 blocks below the line
		_add_mountain(Vector2(x, y))
		_make_clouds()
		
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
	
func _make_clouds() -> void:
	var spacing := (level_width_blocks + 6.0) / cloud_count # spread evenly over the level
	for i in cloud_count:
		var size: Vector2 = CLOUD_SIZES[i % 2] * BLOCK # alternate the two shapes
		var cloud := Polygon2D.new()
		cloud.polygon = PackedVector2Array([Vector2.ZERO, Vector2(size.x, 0), size, Vector2(0, size.y)])
		cloud.color = cloud_color
		cloud.position = Vector2(i * spacing * BLOCK, -randf_range(2.0, 5.0) * BLOCK)
		add_child(cloud)
		_clouds.append(cloud)
		
func _process(delta: float) -> void:
	var span := (level_width_blocks + 6.0) * BLOCK
	for cloud in _clouds:
		cloud.position.x -= cloud_drift * BLOCK * delta
		if cloud.position.x < -3.0 * BLOCK: # drifted off the left edge
			cloud.position.x += span # wrap around to the right
