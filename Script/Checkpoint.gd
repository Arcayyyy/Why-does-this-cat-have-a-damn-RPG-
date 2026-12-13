extends Area2D

var IsActive := false
@onready var Cercle = $Cercle
@onready var AnimPl := $AnimPl
@onready var ParticleEmitter = $ParticleEffect
@onready var Sprite := $Sprite
@onready var CheckpointContainer

func _ready() -> void:
	Cercle.modulate = Color(0, 0, 100, 0)
	CheckpointContainer = get_node("/root/Level/CheckpointsContainer")
	if GLOBAL.CurrentMode == "Hard":
		Sprite.visible = false


func OnPlayerEntered(body: Node2D) -> void:
	if !IsActive:
		if GLOBAL.CurrentMode != "Hard":
			if body is PlayerClass:
				SP.PlaySound("Checkpoint", 0.0, 1.0, 1.0)
				IsActive = true
				GLOBAL.CurrentCheckpoint = int(name)
				AnimPl.play("Taken")
				await get_tree().create_timer(0.9).timeout
				Cercle.visible = true
				AnimPl.play("Cercle")
			for Checkpoint in CheckpointContainer.get_children():
				if Checkpoint.name != str(GLOBAL.CurrentCheckpoint):
					Checkpoint.Cercle.visible = false


func EmitParticle():
	ParticleEmitter.emitting = true
