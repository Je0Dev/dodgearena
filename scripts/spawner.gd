class_name EnemySpawner
extends Node2D

## Spawns homing enemies at the arena edges. Cadence, speed, and the alive cap
## all come from the pure Difficulty ramp so tuning stays in one place.

@export var enemy_scene: PackedScene

var _difficulty := Difficulty.new()
var _enemies: Array[Enemy] = []
var _time_elapsed: float = 0.0

func _ready() -> void:
	$Timer.timeout.connect(_on_spawn_timer)
	$Timer.start(Constants.ENEMY_SPAWN_INTERVAL_BASE)

## Fresh-run state: forget living enemies and restart the ramp.
func reset() -> void:
	_enemies.clear()
	_time_elapsed = 0.0
	$Timer.start(Constants.ENEMY_SPAWN_INTERVAL_BASE)

func _process(delta: float) -> void:
	_time_elapsed += delta
	$Timer.wait_time = _difficulty.spawn_interval(_time_elapsed)

func _on_spawn_timer() -> void:
	if _enemies.size() >= _difficulty.max_alive(_time_elapsed):
		return
	var player := get_tree().get_first_node_in_group("player")
	if player == null:
		return
	var enemy := enemy_scene.instantiate() as Enemy
	add_child(enemy)
	enemy.setup(player, _difficulty.enemy_speed(_time_elapsed))
	enemy.global_position = _random_edge_position()
	_enemies.append(enemy)

## Pick one of the four play-area edges, just inside the walls.
func _random_edge_position() -> Vector2:
	var inner := Rect2(40.0, 40.0, 1200.0, 640.0)
	match randi() % 4:
		0:
			return Vector2(inner.position.x, randf_range(inner.position.y, inner.end.y))
		1:
			return Vector2(inner.end.x, randf_range(inner.position.y, inner.end.y))
		2:
			return Vector2(randf_range(inner.position.x, inner.end.x), inner.position.y)
		_:
			return Vector2(randf_range(inner.position.x, inner.end.x), inner.end.y)