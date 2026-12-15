extends Area2D
class_name InteractionArea
var responses: Array[Callable] = []
func _ready() -> void:
	for child in get_children():
		if not child.is_in_group("response"): continue
		responses.append(child.response)
	if responses.is_empty(): return
	body_entered.connect(_on_entered)
	body_exited.connect(_on_exited)
func _on_entered(body: Node2D) -> void:
	if not body == Game.player: return
	for response in responses:
		Signals.subscribe(body.interaction, response)

func _on_exited(body: Node2D) -> void:
	if not body == Game.player: return
	for response in responses:
		Signals.unsubscribe(body.interaction, response)
