extends CanvasLayer

## Full-screen overlay shown when a run ends. Reports the final score and best
## score, then waits for the arena script to restart the run.

@onready var _score_label: Label = %ScoreLabel
@onready var _best_label: Label = %BestLabel

func show_score(score: int, best: int) -> void:
	_score_label.text = "Final Score: %d" % score
	_best_label.text = "Best: %d" % best
	visible = true

func hide_overlay() -> void:
	visible = false