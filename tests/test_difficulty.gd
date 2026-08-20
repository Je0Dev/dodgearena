extends GutTest

## Covers the pure difficulty ramp: survival time drives spawn cadence,
## enemy speed, and max concurrent enemies. See scripts/difficulty.gd.

func test_spawn_interval_starts_base_and_ramps_down() -> void:
	var difficulty := Difficulty.new()
	assert_almost_eq(
		difficulty.spawn_interval(0.0),
		Constants.ENEMY_SPAWN_INTERVAL_BASE,
		0.001
	)
	assert_lt(difficulty.spawn_interval(30.0), difficulty.spawn_interval(0.0))
	assert_almost_eq(
		difficulty.spawn_interval(999.0),
		Constants.ENEMY_SPAWN_INTERVAL_MIN,
		0.001
	)


func test_enemy_speed_starts_base_and_ramps_up() -> void:
	var difficulty := Difficulty.new()
	assert_almost_eq(
		difficulty.enemy_speed(0.0),
		Constants.ENEMY_SPEED_BASE,
		0.001
	)
	assert_gt(difficulty.enemy_speed(30.0), difficulty.enemy_speed(0.0))
	assert_almost_eq(
		difficulty.enemy_speed(999.0),
		Constants.ENEMY_SPEED_MAX,
		0.001
	)


func test_max_alive_ramps_from_one_and_clamps() -> void:
	var difficulty := Difficulty.new()
	assert_eq(difficulty.max_alive(0.0), 1)
	assert_eq(difficulty.max_alive(999.0), Constants.ENEMY_MAX_ALIVE)


func test_ramp_is_monotonic_after_full_ramp() -> void:
	var difficulty := Difficulty.new()
	# Past the ramp window every value must stay clamped, never overshoot.
	assert_almost_eq(
		difficulty.spawn_interval(Constants.DIFFICULTY_RAMP_SECS * 2.0),
		Constants.ENEMY_SPAWN_INTERVAL_MIN,
		0.001
	)
	assert_almost_eq(
		difficulty.enemy_speed(Constants.DIFFICULTY_RAMP_SECS * 2.0),
		Constants.ENEMY_SPEED_MAX,
		0.001
	)