class_name Scoring
extends RefCounted

## Pure score/lives state. Emits signals so the HUD reacts instead of polling.

signal score_changed(value: int)
signal lives_changed(value: int)
signal game_over

var score: int = 0
var lives: int = Constants.PLAYER_START_LIVES

func add_score(points: int) -> void:
	score += points
	score_changed.emit(score)

func lose_life() -> void:
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0:
		game_over.emit()

func reset() -> void:
	score = 0
	lives = Constants.PLAYER_START_LIVES
	score_changed.emit(score)
	lives_changed.emit(lives)