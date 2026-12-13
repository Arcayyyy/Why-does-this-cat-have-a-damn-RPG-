extends Area2D

func _ready() -> void:
	connect("body_entered", Callable(self, "OnPlayerEnter"))


func OnPlayerEnter(body: Node2D):
	if body is PlayerClass:
		body.Retry()
