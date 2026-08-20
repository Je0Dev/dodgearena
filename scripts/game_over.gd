extends CanvasLayer

## Full-screen overlay shown when a run ends. Reports the final score and
## waits for the arena script to restart the run.

@onready var _score_label: Label = %ScoreLabel

func show_score(score: int) -> void:
	_score_label.text = "Final Score: %d" % score
	visible = true

func hide_overlay() -> void:
	visible = false