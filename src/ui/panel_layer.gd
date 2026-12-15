extends CanvasLayer
class_name PanelLayer

func _ready() -> void:
	Game.panel_layer = self
func open():
	show()
	Game.player.cancel_movement()
	Signals.subscribe(Game.player.input, close)
func close():
	hide()
	Signals.unsubscribe(Game.player.input, close)
	Game.player.allow_movement()
