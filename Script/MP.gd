extends Node

var MenuIntro = preload("res://Import/Musics/Menu/Main_intro.wav")
var MenuLoop = preload("res://Import/Musics/Menu/Main_loop.wav")
var EndSong = preload("res://Import/Musics/ENd/cat.wav")
var GameSong = preload("res://Import/Musics/Game/MainSong.wav")
var GoofyMusic = preload("res://Import/Musics/Game/GoofyMusic.wav")
var ASP = null


func PlaySong(MusicName: String, DB: float):
	var Stream = null
	if MusicName == "MenuIntro":
		Stream = MenuIntro
	elif MusicName == "MenuLoop":
		Stream = MenuLoop
	elif MusicName == "EndSong":
		Stream = EndSong
	elif MusicName == "GameSong":
		Stream = GameSong
	elif MusicName == "GoofySong":
		Stream = GoofyMusic
	else:
		return
	ASP = AudioStreamPlayer.new()
	ASP.stream = Stream
	ASP.name = "Music Player"
	add_child(ASP)
	ASP.play()
	ASP.set_volume_db(DB)
	await ASP.finished
	ASP.queue_free()
