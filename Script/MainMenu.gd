extends Control

@onready var AnimPL = $AnimPl
@onready var Background := $Background
@onready var EasyButton = $SettingMenu/EasyButton
@onready var HardButton = $SettingMenu/HardButton
@onready var Explication = $SettingMenu/Explanation
@onready var Explication2 = $SettingMenu/Explanation2
@onready var SpeedrunButton = $SettingMenu/Speedrun
@onready var JumpscareButton = $SettingMenu/Jumpscare
@onready var PlayButton := $SettingMenu/PlayButton
@onready var LevelScene := preload("res://Scene/Level.tscn")

var SelectedButton := "Easy"
var ShaderTime := 0.0
var IsEasyButtonPressed := true
var IsHardButtonPressed := false
var ButtonTextures := {}


func _ready() -> void:
	for CurrentButton in [EasyButton, HardButton]:
		ButtonTextures[CurrentButton] = {
			"normal": CurrentButton.texture_normal,
			"hover": CurrentButton.texture_hover,
		}
	Explication2.visible = false
	EasyButton.connect("pressed", Callable(self, "EasyButtonPressed"))
	HardButton.connect("pressed", Callable(self, "HardButtonPressed"))
	JumpscareButton.connect("pressed", Callable(self, "OnJumpscareButtonPressed"))
	PlayButton.connect("mouse_entered", Callable(self, "PlayButtonHovered"))
	PlayButton.connect("pressed", Callable(self, "PlayButtonPressed"))
	ActualizeButtonVisual()


func _process(delta: float) -> void:
	ShaderTime += delta
	Background.material.set_shader_parameter("time_val", ShaderTime)
	Background.material.set_shader_parameter("spin_time", ShaderTime/4)


func StartSong():
	await MP.PlaySong("MenuIntro", -15)
	while true:
		await MP.PlaySong("MenuLoop", -15)


func EasyButtonPressed():
	if SelectedButton == "Easy":
		return
	SelectedButton = "Easy"
	ActualizeButtonVisual()


func HardButtonPressed():
	if SelectedButton == "Hard":
		return
	SelectedButton = "Hard"
	ActualizeButtonVisual()


func ActualizeButtonVisual():
	SetButtonLooksPressed(EasyButton, SelectedButton == "Easy")
	SetButtonLooksPressed(HardButton, SelectedButton == "Hard")
	if SelectedButton == "Easy":
		Explication.text = "Recommended for a first
	playthrough: you have
	access to every checkpoint"
	elif SelectedButton == "Hard":
		Explication.text = "NOT Recommended for a first
playthrough: you can't take
any checkpoint and must
take every coin to finish
the game"


func OnJumpscareButtonPressed():
	if JumpscareButton.button_pressed:
		Explication2.visible = true
		Explication2.text = "Every minute, you
have 10% to be
brutaly jumpscared
by Foxy"
	else:
		Explication2.visible = false


func SetButtonLooksPressed(CurrentButton: TextureButton, LookPressed: bool):
	if LookPressed:
		CurrentButton.texture_normal = CurrentButton.texture_pressed
		CurrentButton.texture_hover = CurrentButton.texture_pressed
	else:
		CurrentButton.texture_normal = ButtonTextures[CurrentButton]["normal"]
		CurrentButton.texture_hover = ButtonTextures[CurrentButton]["hover"]


func PlayButtonHovered():
	SP.PlaySound("Hover", -20, 1.0, 1.0)


func PlayButtonPressed():
	SP.PlaySound("Click", -5, 1.0, 1.0)
	PlayButton.disabled = true
	AnimPL.play("EndAnimation")
	for Song in MP.get_children():
		while Song.volume_db > -30:
				MP.ASP.volume_db -= 2
				await get_tree().create_timer(0.05).timeout
		Song.queue_free()
	await get_tree().create_timer(2.0).timeout
	GLOBAL.CurrentMode = SelectedButton
	GLOBAL.RandomJumpscare = JumpscareButton.button_pressed
	GLOBAL.SpeedrunTime = SpeedrunButton.button_pressed
	get_tree().change_scene_to_packed.bind(LevelScene).call_deferred()
