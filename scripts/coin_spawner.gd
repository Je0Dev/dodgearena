class_name CoinSpawner
extends Node2D

## Periodically scatters coins around the arena, capped at MAX_COINS, and
## relays each pickup so the arena can add score.

signal coin_collected

@export var coin_scene: PackedScene

var _coins: Array[Coin] = []

func _ready() -> void:
	$Timer.timeout.connect(_on_spawn_timer)
	$Timer.start(Constants.COIN_SPAWN_SECS)

## Fresh-run state: forget living coins and restart the scatter timer.
func reset() -> void:
	_coins.clear()
	$Timer.start(Constants.COIN_SPAWN_SECS)

func _on_spawn_timer() -> void:
	if _coins.size() >= Constants.MAX_COINS:
		return
	var coin := coin_scene.instantiate() as Coin
	add_child(coin)
	coin.global_position = _random_position()
	coin.collected.connect(_on_coin_collected)
	coin.tree_exited.connect(func() -> void: _coins.erase(coin))
	_coins.append(coin)

func _on_coin_collected(_coin: Coin) -> void:
	coin_collected.emit()

## A spot inside the play area, away from the walls.
func _random_position() -> Vector2:
	return Vector2(randf_range(40.0, 1240.0), randf_range(40.0, 680.0))