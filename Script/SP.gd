extends Node

var HoverSound := preload("res://Import/Sounds/Hover.wav")
var ClickSound := preload("res://Import/Sounds/ClickButton.wav")
var FoxyScreamer := preload("res://Import/Sounds/screamre foxy.wav")
var ExplosionSound := preload("res://Import/Sounds/explosion.wav")
var HitTheGroundSound := preload("res://Import/Sounds/HitTheGround.wav")
var TakeCoin := preload("res://Import/Sounds/TakeCoin.wav")
var TakeCheckpoint := preload("res://Import/Sounds/TakeCheckpoint.wav")


func PlaySound(SoundName: String, DB: float, SmallestPitch: int, BiggestPitch):
	var Stream = null
	if SoundName == "Hover":
		Stream = HoverSound
	elif SoundName == "Click":
		Stream = ClickSound
	elif SoundName == "FoxyScreamer":
		Stream = FoxyScreamer
	elif SoundName == "Explosion":
		Stream = ExplosionSound
	elif SoundName == "HitGround":
		Stream = HitTheGroundSound
	elif SoundName == "TakeCoin":
		Stream = TakeCoin
	elif SoundName == "Checkpoint":
		Stream = TakeCheckpoint
	else:
		return
	var ASP = AudioStreamPlayer.new()
	ASP.stream = Stream
	ASP.name = "SFX Player"
	ASP.bus = "SFX"
	ASP.pitch_scale = randf_range(SmallestPitch, BiggestPitch)
	add_child(ASP)
	ASP.set_volume_db(DB)
	ASP.play()
	await ASP.finished
	ASP.queue_free()
	ASP = null
