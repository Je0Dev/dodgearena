extends CharacterBody2D

## The player body. Input comes from the Input Map actions defined in
## project.godot; arena walls block it via move_and_slide().

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)
	velocity = direction * Constants.PLAYER_SPEED
	if direction != Vector2.ZERO:
		# Rotate so the diamond's tip leads the way, giving a sense of facing.
		rotation = lerp_angle(rotation, direction.angle(), 0.2)
	move_and_slide()