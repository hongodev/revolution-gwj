extends CharacterBody2D


@export var max_speed = 300.0

func _physics_process(delta: float) -> void:

	if Input.is_action_just_pressed("action_interact") and is_on_floor():
		pass

	var direction := Input.get_vector("movement_left", "movement_right", "movement_up", "movement_down").normalized()
	if direction:
		velocity = direction * max_speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()
