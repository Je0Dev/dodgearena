extends GutTest

## Covers best-score persistence in scripts/highscore.gd. Tests use their own
## save path so they never touch the player's real high score.

func test_save_then_load_round_trips() -> void:
	var highscore := HighScore.new()
	highscore.save_path = "user://test_highscore_roundtrip.txt"
	highscore.save_best(1234)
	assert_eq(highscore.load_best(), 1234)


func test_load_without_save_returns_zero() -> void:
	var highscore := HighScore.new()
	highscore.save_path = "user://test_highscore_missing.txt"
	assert_eq(highscore.load_best(), 0)