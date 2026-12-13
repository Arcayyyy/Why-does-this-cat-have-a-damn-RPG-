extends Node2D

@onready var AnimPl = $AnimPl
@onready var Area := $Area2D
@onready var AnimSprite = $AnimatedSprite2D
@onready var Player

signal CoinUIAnimation
var HasBeenTaken := false


func _ready() -> void:
	AnimSprite.scale = Vector2(3.0, 3.0)
	Player = get_node("/root/Level/Player")
	Area.connect("body_entered", Callable(self, "IsTaken"))


func IsTaken(body: Node2D):
	if body is PlayerClass && !HasBeenTaken:
		SP.PlaySound("TakeCoin", 0, 1.0, 1.0)
		GLOBAL.CurrentCoinsCollected += 1
		Player.LastCoinGot = self
		CoinUIAnimation.emit()
		HasBeenTaken = true
		AnimPl.play("GetACoin")
		await get_tree().create_timer(1.0).timeout
		AnimSprite.visible = false
