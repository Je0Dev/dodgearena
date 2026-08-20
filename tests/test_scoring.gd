extends GutTest

## Covers the pure score/lives state in scripts/scoring.gd. The HUD never
## polls; it reacts to the signals this module emits.

var _game_over_emitted := false

func _on_game_over() -> void:
	_game_over_emitted = true

func test_add_score_increases_score() -> void:
	var scoring := Scoring.new()
	scoring.add_score(Constants.COIN_VALUE)
	scoring.add_score(Constants.COIN_VALUE)
	assert_eq(scoring.score, Constants.COIN_VALUE * 2)


func test_lose_life_decrements_lives() -> void:
	var scoring := Scoring.new()
	scoring.lose_life()
	assert_eq(scoring.lives, Constants.PLAYER_START_LIVES - 1)


func test_no_game_over_while_lives_remain() -> void:
	var scoring := Scoring.new()
	scoring.game_over.connect(_on_game_over)
	scoring.lose_life()
	assert_false(_game_over_emitted)


func test_game_over_at_zero_lives() -> void:
	var scoring := Scoring.new()
	scoring.game_over.connect(_on_game_over)
	for _i in Constants.PLAYER_START_LIVES:
		scoring.lose_life()
	assert_true(_game_over_emitted)
	assert_eq(scoring.lives, 0)


func test_reset_restores_initial_state() -> void:
	var scoring := Scoring.new()
	scoring.add_score(50)
	scoring.lose_life()
	scoring.reset()
	assert_eq(scoring.score, 0)
	assert_eq(scoring.lives, Constants.PLAYER_START_LIVES)