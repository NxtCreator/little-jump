extends Node2D

@onready var goal = $Goal
@onready var coin_label: Label = $CanvasLayer/CoinLabel
var coins_left := 0

func _ready() -> void:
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
	$CanvasLayer/WinText.visible = true
	
