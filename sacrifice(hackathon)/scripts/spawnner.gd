extends Node2D

@onready var enemy = preload("res://scenes/Slime.tscn")
func _ready():
	print("Spawner is ready")


func _on_timer_timeout() -> void:
	print("Spawning enemy...")
	var ene = enemy.instantiate()
	ene.position = position
	get_tree().current_scene.add_child(ene)
	print("timeout")
