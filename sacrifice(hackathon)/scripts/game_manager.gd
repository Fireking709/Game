extends Node

var score = 0

@onready var score_label = $"Score Label"

var current_wave: int
@export var slime_scene: PackedScene



func add_point():
	score += 1
	score_label.text = "Coins: " + str(score)
