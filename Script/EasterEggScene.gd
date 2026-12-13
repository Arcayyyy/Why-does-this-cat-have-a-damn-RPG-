extends Control

@onready var AnimPl = $AnimationPlayer


func _ready() -> void:
	AnimPl.play("FadeIn")

func PlayGoofyAhhMusic():
	MP.PlaySong("GoofySong", 0)
