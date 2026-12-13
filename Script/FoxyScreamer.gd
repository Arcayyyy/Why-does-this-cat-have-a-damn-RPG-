extends CanvasLayer

@onready var AnimSprite = $AnimatedSprite2D


func _ready() -> void:
	SP.PlaySound("FoxyScreamer", -20, 1.0, 1.0)
	await get_tree().create_timer(1.1).timeout
	queue_free()
