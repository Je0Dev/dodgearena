class_name Enemy
extends CharacterBody2D

## A homing enemy. Follows the player and collides with walls only, so it
## never shoves the player; damage is detected by the player's HurtBox.

var _target: Node2D
var _speed: float = Constants.ENEMY_SPEED_BASE

func setup(target: Node2D, move_speed: float) -> void:
	_target = target
	_speed = move_speed

func _physics_process(_delta: float) -> void:
	if _target == null:
		return
	var to_target := _target.global_position - global_position
	var direction := to_target.normalized()
	velocity = direction * _speed
	# Tip of the triangle leads the way toward the target.
	rotation = lerp_angle(rotation, direction.angle(), 0.2)
	move_and_slide()