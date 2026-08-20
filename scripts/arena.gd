extends Node2D

## Owns the Scoring state, wires entity signals to it and the HUD, and runs
## the game-over/restart flow. Stays responsive while paused so R restarts.

var _scoring := Scoring.new()
var _high_score := HighScore.new()

@onready var _hud: CanvasLayer = $HUD
@onready var _player: CharacterBody2D = $Player
@onready var _spawner: EnemySpawner = $Spawner
@onready var _coin_spawner: CoinSpawner = $CoinSpawner
@onready var _camera: Camera2D = $Camera2D
@onready var _game_over_layer: CanvasLayer = $GameOver

func _ready() -> void:
	_player.hit.connect(_on_player_hit)
	_coin_spawner.coin_collected.connect(_on_coin_collected)
	_scoring.score_changed.connect(_hud.set_score)
	_scoring.lives_changed.connect(_hud.set_lives)
	_scoring.game_over.connect(_on_game_over)
	_hud.set_score(_scoring.score)
	_hud.set_lives(_scoring.lives)

func _process(_delta: float) -> void:
	# Arena runs with process_mode ALWAYS, so this still fires while paused.
	if _game_over_layer.visible and Input.is_action_just_pressed("restart"):
		_restart()

func _on_player_hit() -> void:
	_camera.shake(0.5)
	_scoring.lose_life()

func _on_coin_collected() -> void:
	_scoring.add_score(Constants.COIN_VALUE)

func _on_game_over() -> void:
	var best := _high_score.load_best()
	if _scoring.score > best:
		best = _scoring.score
		_high_score.save_best(best)
	_game_over_layer.show_score(_scoring.score, best)
	get_tree().paused = true

func _restart() -> void:
	get_tree().paused = false
	for enemy in _spawner.get_children():
		if enemy is Enemy:
			enemy.queue_free()
	for coin in _coin_spawner.get_children():
		if coin is Coin:
			coin.queue_free()
	_spawner.reset()
	_coin_spawner.reset()
	_player.reset()
	_player.global_position = Vector2(640, 360)
	_scoring.reset()
	_game_over_layer.hide_overlay()