class_name Difficulty
extends RefCounted

## Pure difficulty ramp: survival time in seconds drives enemy spawn cadence,
## enemy speed, and max concurrent enemies. Side-effect-free so GUT can test
## it without a scene.

func spawn_interval(time_elapsed: float) -> float:
	var factor := _ramp_factor(time_elapsed)
	return lerpf(
		Constants.ENEMY_SPAWN_INTERVAL_BASE,
		Constants.ENEMY_SPAWN_INTERVAL_MIN,
		factor
	)


func enemy_speed(time_elapsed: float) -> float:
	var factor := _ramp_factor(time_elapsed)
	return lerpf(Constants.ENEMY_SPEED_BASE, Constants.ENEMY_SPEED_MAX, factor)


func max_alive(time_elapsed: float) -> int:
	var factor := _ramp_factor(time_elapsed)
	return 1 + int(factor * float(Constants.ENEMY_MAX_ALIVE - 1))


## Linear ramp from 0 to 1 over the difficulty window, then clamped.
func _ramp_factor(time_elapsed: float) -> float:
	return clampf(time_elapsed / Constants.DIFFICULTY_RAMP_SECS, 0.0, 1.0)