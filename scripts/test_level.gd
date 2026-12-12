extends Node2D

const BLOCK := 92.0
const PLAYER_SCENE := preload("res://player.tscn")
const GOAL_SCENE := preload("res://goal.tscn")
const COIN_SCENE := preload("res://coin.tscn")


@export var ledge_color := Color("#cdd0d9")
@export var block_color := Color("#424252")

@onready var coin_label: Label = $CanvasLayer/CoinLabel
var goal
var player: Player
var coins_left := 0
var width_blocks := 0
var height_blocks := 0
var _finished := false # set once on win or fall, so we only trigger once

func _ready() -> void:
	build()   # spawn everything first, so coins and the goal exist below
	var coins := get_tree().get_nodes_in_group("coins")
	coins_left = coins.size()
	for coin in coins:
		coin.collected.connect(_on_coin_collected)
	goal.arrived.connect(_on_arrived)
	_update_hud()
	goal.set_active(coins_left == 0) # a level with no coins starts unlocked

func _on_coin_collected() -> void:
	coins_left -= 1
	_update_hud()
	if coins_left == 0:
		goal.set_active(true)

func _update_hud() -> void:
	coin_label.text = str(coins_left)

func _on_arrived():
	_finished = true
	$CanvasLayer/WinText.visible = true
	await  get_tree().create_timer(2.0).timeout # let the burst and spin play
	Game.next_level()
	
func _fit_camera() -> void:
	var view := get_viewport_rect().size
	var level := width_blocks * BLOCK
	var level_w := width_blocks * BLOCK 
	var level_h := height_blocks * BLOCK
	var w := maxf(level_w + 2.0 * BLOCK, view.x) # at least a screen wide, with a block of margin
	var h := maxf(level_h + 2.0 * BLOCK, view.y)
	var left := (level_w - w) * 0.5 # center the box on the level
	$Camera2D.set_bounds(Rect2i(int(left), int(BLOCK - h), int(w), int(h)))

# --- level builder ---

func build() -> void:
	var rows := Game.current_map().strip_edges().split("\n")
	height_blocks = rows.size()
	width_blocks = rows[0].length()
	for r in height_blocks:
		for c in rows[r].length():
			# text row 0 is the TOP, so flip it: z counts up from the bottom
			var cell := Vector2i(c, height_blocks - 1 - r)
			match rows[r][c]:
				"=": _make_platform(cell, false)
				"#": _make_platform(cell, true)
				"@": _spawn_player(cell)
				"o": _spawn(COIN_SCENE, cell)
				"G": goal = _spawn(GOAL_SCENE, cell)
	_fit_camera()

func _cell_center(cell: Vector2i) -> Vector2:
	return Vector2(cell.x + 0.5, -(cell.y + 0.5)) * BLOCK   # up is negative y

func _spawn(scene: PackedScene, cell: Vector2i) -> Node2D:
	var node: Node2D = scene.instantiate()
	node.position = _cell_center(cell)   # BEFORE add_child, so their _ready() sees it
	add_child(node)
	return node

func _spawn_player(cell: Vector2i) -> void:
	player = PLAYER_SCENE.instantiate() as Player
	player.position = _cell_center(cell) + Vector2(0, BLOCK * 0.5 - 17.0)   # feet on the cell floor
	add_child(player)
	$Camera2D.target = player
	$Camera2D.global_position = player.global_position

func _make_platform(cell: Vector2i, solid: bool) -> void:
	var size := Vector2(BLOCK, BLOCK) if solid else Vector2(BLOCK, BLOCK * 0.25)
	var half := size * 0.5
	var body := StaticBody2D.new()
	body.position = Vector2(cell.x, -cell.y - 1) * BLOCK + half   # ledges hug the TOP of the cell
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = size
	shape.shape = rect
	body.add_child(shape)
	var look := Polygon2D.new()
	look.polygon = PackedVector2Array([
		Vector2(-half.x, -half.y), Vector2(half.x, -half.y), half, Vector2(-half.x, half.y)])
	look.color = block_color if solid else ledge_color
	body.add_child(look)
	add_child(body)

func _physics_process(delta: float) -> void:
	if _finished or player == null:
		return
	if player.global_position.y > 1.5 * BLOCK: # well below the floor line
		_finished = true
		Game.restart_level()
