extends Area2D

var EastereggScene := preload("res://Scene/easter_egg.tscn")

func _ready() -> void:
	connect("body_entered", Callable(self, "TeleportPlayer"))

func TeleportPlayer(body: Node2D):
	if body is PlayerClass:
		for Song in MP.get_children():
			Song.queue_free()
		get_tree().change_scene_to_packed.bind(EastereggScene).call_deferred()
