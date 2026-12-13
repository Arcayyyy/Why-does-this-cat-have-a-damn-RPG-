extends CharacterBody2D

var ExplosionScene := preload("res://Scene/Explosion.tscn")
@onready var BulletAndExplosionCont

var Direction: Vector2
var Gravity := 980.0
var Strenght := 600.0
var ExplosionCoordinates :Vector2


func _ready() -> void:
	BulletAndExplosionCont = get_node("/root/Level/BulletAndExplosionContainer")
	velocity = Direction * Strenght
	rotation = Direction.angle()


func _physics_process(delta: float) -> void:
	velocity.y += Gravity * delta
	rotation = velocity.angle()
	var collision := move_and_collide(velocity * delta)
	if collision:
		CreateExplosion(global_position)
		queue_free()



func CreateExplosion(ExplosionPosition: Vector2):
	var ExplosionInstance := ExplosionScene.instantiate()
	ExplosionInstance.global_position = ExplosionPosition
	BulletAndExplosionCont.add_child(ExplosionInstance)
