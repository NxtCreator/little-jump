extends Node2D

func _ready() -> void:
	$Goal.arrived.connect(_on_arrived)


func _on_arrived():
	print("Level complete")
