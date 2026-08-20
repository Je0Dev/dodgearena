extends CanvasLayer

## Reacts to score/lives updates pushed from the arena's Scoring signals.

@onready var _score_label: Label = %ScoreLabel
@onready var _lives_label: Label = %LivesLabel

func set_score(value: int) -> void:
	_score_label.text = "Score: %d" % value

func set_lives(value: int) -> void:
	_lives_label.text = "Lives: %d" % value