class_name Coin
extends Area2D

## A collectible. Detects the player body and reports the pickup so the arena
## can score it; the coin then removes itself.

signal collected

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	$Lifetime.wait_time = Constants.COIN_LIFETIME_SECS
	$Lifetime.start()

func _on_body_entered(_body: Node2D) -> void:
	collected.emit()
	queue_free()