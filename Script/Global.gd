extends Node

@onready var Player
var CurrentMode := "Easy"
var SpeedrunTime := false
var RandomJumpscare := false
var FinalTime := ""

var CurrentCheckpoint := 0
var CurrentCoinsCollected := 0

func _ready() -> void:
	if get_node_or_null("/root/Level/Player") != null:
		Player = get_node("/root/Level/Player")
	RenderingServer.set_default_clear_color(Color.BLACK)


func ShowCoinUI():
	if is_instance_valid(Player):
		Player.AnimPl.play("CoinUI")


func Probability(Pourcentage: float) -> bool:
	var RandomValue = RandomNumberGenerator.new()
	RandomValue.randomize()
	if RandomValue.randf() < Pourcentage/100:
		return true
	else:
		return false
