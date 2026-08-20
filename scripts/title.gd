extends Node2D

## Title screen. Enter (the `restart` action also maps to Return) swaps to
## the arena scene; the best score is read straight from HighScore.

@onready var _best_label: Label = %BestLabel

func _ready() -> void:
	_best_label.text = "Best: %d" % HighScore.new().load_best()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("res://scenes/arena.tscn")