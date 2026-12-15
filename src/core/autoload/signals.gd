extends Node


func subscribe(source: Signal, target: Callable):
	if not source.is_connected(target): source.connect(target)
func unsubscribe(source: Signal, target: Callable):
	if source.is_connected(target): source.disconnect(target)
