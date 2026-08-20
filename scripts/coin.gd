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
	# Burst and fade out instead of vanishing instantly. Deferred because the
	# physics callback blocks direct changes to the Area2D state.
	set_deferred("monitoring", false)
	$Body.visible = false
	$Burst.restart()
	get_tree().create_timer(Constants.COIN_BURST_SECS).timeout.connect(queue_free)
