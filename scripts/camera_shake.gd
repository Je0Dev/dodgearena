extends Camera2D

## Adds a decaying shake to the static arena camera. Trauma-driven so hits
## feel sharper without manual timing.

@export var shake_decay: float = 5.0
@export var max_offset: float = 20.0

var _trauma: float = 0.0

func shake(amount: float = 1.0) -> void:
	_trauma = minf(_trauma + amount, 1.0)

func _process(delta: float) -> void:
	_trauma = maxf(_trauma - shake_decay * delta, 0.0)
	var strength := _trauma * _trauma * max_offset
	offset = Vector2(
		randf_range(-1.0, 1.0) * strength,
		randf_range(-1.0, 1.0) * strength
	)