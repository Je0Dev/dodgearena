extends CharacterBody2D

## The player body. Input comes from the Input Map actions defined in
## project.godot; arena walls block it via move_and_slide(). The HurtBox
## Area2D detects enemy bodies and drives a short invulnerability window.

signal hit

@onready var _body: Polygon2D = $Body
@onready var _hurt_box: Area2D = $HurtBox

var _invulnerable_until_msec: int = 0

func _ready() -> void:
	_hurt_box.body_entered.connect(_on_hurt_body)

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)
	velocity = direction * Constants.PLAYER_SPEED
	if direction != Vector2.ZERO:
		# Rotate so the diamond's tip leads the way, giving a sense of facing.
		rotation = lerp_angle(rotation, direction.angle(), 0.2)
	move_and_slide()

func _process(_delta: float) -> void:
	# Blink while invulnerable so the window reads clearly.
	if _is_invulnerable():
		_body.visible = int(Time.get_ticks_msec() / 100) % 2 == 0
	else:
		_body.visible = true

func _on_hurt_body(_hurt_body: Node2D) -> void:
	if _is_invulnerable():
		return
	_invulnerable_until_msec = Time.get_ticks_msec() \
		+ int(Constants.PLAYER_INVULNERABLE_SECS * 1000.0)
	$Burst.restart()
	hit.emit()

func _is_invulnerable() -> bool:
	return Time.get_ticks_msec() < _invulnerable_until_msec

## Back to spawn conditions for a fresh run.
func reset() -> void:
	rotation = 0.0
	_invulnerable_until_msec = 0
	visible = true
	_body.visible = true