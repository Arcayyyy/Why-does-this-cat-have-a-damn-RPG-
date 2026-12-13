extends Node2D

@onready var FoxyScreamerScene := preload("res://Scene/FoxyScreamer.tscn")
@onready var EndScreen := preload("res://Scene/FinalScreen.tscn")
var TotalCoins : int

@onready var PlayerSpawnPosition := $PlayerSpawnPosition
@onready var Player := $Player
@onready var AnimPl := $AnimationPlayer
@onready var CoinContainer := $CoinContainer
@onready var CoinUIText := $UI/Control/RichTextLabel
@onready var Exit := $Exit

var Seconds := 0
var Minutes := 0
var Hours := 0
var TotalTime := ""

@onready var CheckpointLabel := $TextContainer/Checkpoint
@onready var FinalLabel := $TextContainer/Final
@onready var SpikesLabel := $TextContainer/Spike
@onready var ResetLabel := $TextContainer/CheckpointStuff

@onready var TimeControlNode := $UI/Time
@onready var TimeLabel := $UI/Time/Label
@onready var MinuteTimer := $MinuteTimer
@onready var SecondTimer := $SecondTimer


func _ready() -> void:
	if GLOBAL.CurrentMode == "Hard":
		ResetLabel.text = "You can press [color=light_blue]R[color=white]
or [color=light_blue]shift[color=white] to come
back at the start"
		CheckpointLabel.text = ""
		FinalLabel.text = "GG, you're decent. 
I hope you're ready for the final challenge. A mix of all jumps you've encountered so far
Good luck, you'll need it"
		SpikesLabel.text = "Touching spikes sends you back to the start bruh"
	Exit.connect("PlayerBeenIntoExit", PlayerGoInTheExit)
	TotalCoins = CoinContainer.get_child_count()
	for Coin in CoinContainer.get_children():
		Coin.connect("CoinUIAnimation", CoinUIAnimation)
	Player.global_position = PlayerSpawnPosition.global_position
	if GLOBAL.SpeedrunTime:
		TimeControlNode.visible = true
		SecondTimer.connect("timeout", SecondTimerTimeout)
		SecondTimer.start()
	else:
		TimeControlNode.visible = false
	if GLOBAL.RandomJumpscare:
		MinuteTimer.connect("timeout", MinuteTimerTimeout)
		MinuteTimer.start()
	await get_tree().create_timer(1.0).timeout
	while true:
		MP.PlaySong("GameSong", 0)
		await get_tree().create_timer(160.21).timeout


func MinuteTimerTimeout():
	if GLOBAL.Probability(10):
		var FoxyScreamerInstance = FoxyScreamerScene.instantiate()
		add_child(FoxyScreamerInstance)


func SecondTimerTimeout():
	Seconds += 1
	if Seconds == 60:
		Seconds = 0
		Minutes += 1
	if Minutes == 60:
		Minutes = 0
		Hours += 1
	if Hours < 10:
		TotalTime = "0" + str(Hours) + ": "
	else:
		TotalTime = str(Hours) + ": "
	if Minutes < 10:
		TotalTime = TotalTime + "O" + str(Minutes) + ": "
	else:
		TotalTime = TotalTime + str(Minutes) + ": "
	if Seconds < 10 :
		TotalTime = TotalTime + "O" + str(Seconds)
	else:
		TotalTime = TotalTime + str(Seconds)
	ActualizeTimerUI()


func ActualizeTimerUI():
	TimeLabel.text = TotalTime

func PlayerGoInTheExit():
	Player.AnimPl.play("FadeOut")


func GoToEndScreen():
	get_tree().change_scene_to_packed.bind(EndScreen).call_deferred()


func ActualizeCoinUI():
	if GLOBAL.CurrentCoinsCollected < 10:
		CoinUIText.text = "0" + str(GLOBAL.CurrentCoinsCollected) + " / " + str(TotalCoins)
	else:
		CoinUIText.text = str(GLOBAL.CurrentCoinsCollected) + " / " + str(TotalCoins)


func CoinUIAnimation():
	ActualizeCoinUI()
	if AnimPl.is_playing():
		AnimPl.stop()
	AnimPl.play("CoinUI")
