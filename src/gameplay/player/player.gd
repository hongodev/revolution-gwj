extends CharacterBody2D
class_name Player
signal interaction
signal input

@export var max_speed: float = 900.0
var can_move: bool = true
func _ready() -> void:
	Game.player = self
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("movement_any"):
		input.emit()
	if Input.is_action_just_pressed("action_interact"):
		interaction.emit()
	var direction := Input.get_vector("movement_left", "movement_right", "movement_up", "movement_down").normalized()
	if direction and can_move:
		velocity = direction * max_speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
func cancel_movement():
	can_move = false
func allow_movement():
	can_move = true
