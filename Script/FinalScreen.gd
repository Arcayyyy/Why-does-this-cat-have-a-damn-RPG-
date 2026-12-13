extends TextureRect

@onready var AnimPl = $AnimPl
@onready var Level
@onready var SpeedrunControlNode := $SpeedrunStuff
@onready var SpeedrunLabel := $SpeedrunStuff/Time

func _ready() -> void:
	if GLOBAL.SpeedrunTime:
		SpeedrunControlNode.visible = true
		SpeedrunLabel.text = str(GLOBAL.FinalTime)
	else:
		SpeedrunControlNode.visible = false
	AnimPl.play("FadeIn")
	await get_tree().create_timer(1.7).timeout
	MP.PlaySong("EndSong", -40)
	while MP.ASP.get_volume_db() < -23:
		MP.ASP.set_volume_db(MP.ASP.get_volume_db()+2)
		await get_tree().create_timer(0.25).timeout
	await get_tree().create_timer(55.35).timeout
	while true:
		MP.PlaySong("EndSong", -23)
		await get_tree().create_timer(57.6).timeout
