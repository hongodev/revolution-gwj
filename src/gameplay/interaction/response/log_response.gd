extends Node
class_name LogResponse

@export var output: String = "Hello World."
func _ready() -> void:
	add_to_group("response")
func response():
	print(output)
