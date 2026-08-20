extends Node2D

## Owns the Scoring state and wires entity signals to it and the HUD.

var _scoring := Scoring.new()

@onready var _hud: CanvasLayer = $HUD
@onready var _player: CharacterBody2D = $Player
@onready var _coin_spawner: Node2D = $CoinSpawner

func _ready() -> void:
	_player.hit.connect(_on_player_hit)
	_coin_spawner.coin_collected.connect(_on_coin_collected)
	_scoring.score_changed.connect(_hud.set_score)
	_scoring.lives_changed.connect(_hud.set_lives)
	_hud.set_score(_scoring.score)
	_hud.set_lives(_scoring.lives)

func _on_player_hit() -> void:
	_scoring.lose_life()

func _on_coin_collected() -> void:
	_scoring.add_score(Constants.COIN_VALUE)