extends Area2D

signal PlayerBeenIntoExit
@onready var Level := get_parent()

func _ready() -> void:
	connect("body_entered", Callable(self, "GoIntoTheExit"))


func GoIntoTheExit(body: Node2D):
	if GLOBAL.CurrentMode == "Easy":
		PlayerBeenIntoExit.emit()
		SpeedrunTimeManager()
		for Song in MP.get_children():
			while Song.volume_db > -30:
					MP.ASP.volume_db -= 2
					await get_tree().create_timer(0.05).timeout
			Song.queue_free()
	elif GLOBAL.CurrentMode == "Hard" && GLOBAL.CurrentCoinsCollected == Level.TotalCoins:
		PlayerBeenIntoExit.emit()
		SpeedrunTimeManager()
		for Song in MP.get_children():
			while Song.volume_db > -30:
					MP.ASP.volume_db -= 2
					await get_tree().create_timer(0.05).timeout
			Song.queue_free()


func SpeedrunTimeManager():
	if GLOBAL.SpeedrunTime:
		Level.TimeControlNode.visible = false
		Level.SecondTimer.stop()
		if Level.Hours == 0:
			GLOBAL.FinalTime = str(Level.Minutes) + " min " + str(Level.Seconds) + " sec"
		else:
			GLOBAL.FinalTime = str(Level.Hours) + " h " + str(Level.Minutes) + " min " + str(Level.Seconds) + " sec"
