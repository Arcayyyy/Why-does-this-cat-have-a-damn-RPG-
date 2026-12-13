extends CharacterBody2D
class_name PlayerClass

var BulletScene := preload("res://Scene/RPGBullet.tscn")
@onready var ExplosionScene := preload("res://Scene/Explosion.tscn")

@onready var AnimPl := $AnimationPlayer
@onready var CheckpointContainer
@onready var PositionMark
@onready var Camera := $Camera2D

@onready var LeftRaycast := $RaycastManager/LRaycast
@onready var RightRaycast := $RaycastManager/RRaycast
@onready var LeftRaycast2 := $RaycastManager/LRaycast2
@onready var RightRaycast2 := $RaycastManager/RRaycast2

@onready var WeaponCooldown := $ShootCooldown
@onready var CanBeOkayCooldown := $CanBeOkayCooldown

@onready var CoyoteTimer := $CoyoteTimer

@onready var Collision := $CollisionShape2D
@onready var StunAnimation := $StunAnimation
@onready var AnimatedSprite := $AnimatedSprite
@onready var BulletAndExplosionCont := $"../BulletAndExplosionContainer"
@onready var GunSprite := $Gun
@onready var LevelScene

var CoyoteTimerIsActivated := false
var LastCoinGot :Node2D
var WallBounce := 0.3
var CanBeOkay := false
var IsStunned := false
var CanShoot := false
var CanMove := false
var StunLeftGround := false
var ShootCooldown := 1.0

var JumpPower := -585.0
var Gravity := 16.2
var Speed := 500.0
var Acceleration := 12.5
var Friction := 10.5
var StunFriction := 5.0

func _ready() -> void:
	visible = true
	await get_tree().process_frame
	LeftRaycast.enabled = false
	RightRaycast.enabled = false
	StunAnimation.visible = false
	CheckpointContainer = get_node("/root/Level/CheckpointsContainer")
	PositionMark = get_node("/root/Level/PlayerSpawnPosition")
	LevelScene = get_node("/root/Level")
	WeaponCooldown.connect("timeout", Callable(self, "OnShootCooldownEnd"))
	CanBeOkayCooldown.connect("timeout", Callable(self, "OnCanBeOkayCooldownEnd"))
	AnimPl.play("FadeIn")


func _physics_process(delta: float) -> void:
	if CanMove:
		Mouvement(delta)
	if !IsStunned:
		var Direction = get_global_mouse_position()
		GunSprite.look_at(Direction)
		if Input.is_action_just_pressed("Shoot"):
			if CanShoot:
				Shoot()
	if abs(velocity.x) < 100.0:
		AnimatedSprite.play("Idle")
	else:
		AnimatedSprite.play("Running")


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Retry") && is_on_floor():
		Retry()


func GoToEndScene():
	LevelScene.GoToEndScreen()


func Mouvement(delta: float):
	if !IsStunned:
		var XValue :float = Input.get_action_strength("Right") - Input.get_action_strength("Left")
		var Weight :float = delta * (Acceleration if XValue else Friction)
		velocity.x = lerp(velocity.x, XValue * Speed, Weight)
		if GunSprite.transform.x.x < 0:
			GunSprite.position = Vector2(-4,-39)
			AnimatedSprite.flip_h = true
			GunSprite.flip_v = true
		elif GunSprite.transform.x.x >= 0.1:
			GunSprite.position = Vector2(2,-39)
			AnimatedSprite.flip_h = false
			GunSprite.flip_v = false
		if is_on_floor():
			if CoyoteTimerIsActivated:
				CoyoteTimerIsActivated = false
				CoyoteTimer.stop()
		else:
			if !CoyoteTimerIsActivated:
				CoyoteTimer.start()
				CoyoteTimerIsActivated = true
		if Input.is_action_just_released("Jump") && velocity.y < JumpPower / 3:
			velocity.y = JumpPower / 3
		if (is_on_floor() || !CoyoteTimer.is_stopped()) && Input.is_action_just_pressed("Jump"):
			velocity.y = JumpPower
			CoyoteTimerIsActivated = true
			CoyoteTimer.stop()
	else:
		if is_on_floor():
			velocity.x = lerp(velocity.x, 0.0, delta * StunFriction)
			if abs(velocity.x) < 30.0:
				if CanBeOkayCooldown.is_stopped() && !CanBeOkay:
					CanBeOkayCooldown.start()
				if CanBeOkay:
					if LeftRaycast.is_colliding() && !RightRaycast.is_colliding() && !RightRaycast2.is_colliding():
						global_position.x -= 24
					elif !LeftRaycast.is_colliding() && !LeftRaycast2.is_colliding() && RightRaycast.is_colliding():
						global_position.x += 24
					LeftRaycast.enabled = false
					RightRaycast.enabled = false
					AnimatedSprite.visible = true
					GunSprite.visible = true
					StunAnimation.visible = false
					AnimatedSprite.play("Idle")
					global_position.y -= 18
					Collision.global_rotation = 0
					IsStunned = false
			else:
				CanBeOkayCooldown.stop()
		else:
			CanBeOkayCooldown.stop()
	velocity.y += Gravity
	var VelocityBeforeHittingWall := velocity
	if IsStunned && StunLeftGround && velocity.y > 0 && test_move(global_transform, Vector2(0, velocity.y * delta)):
		StunLeftGround = false
		SP.PlaySound("HitGround", 0, 1.0, 1.0)
	move_and_slide()
	if IsStunned:
		if !is_on_floor():
			StunLeftGround = true
	if IsStunned && is_on_wall() && abs(VelocityBeforeHittingWall.x) > 100.0:
		velocity.x = get_wall_normal().x * abs(VelocityBeforeHittingWall.x) * WallBounce
		if velocity.x < 0:
			StunAnimation.flip_h = true
		else:
			StunAnimation.flip_h = false


func Shoot():
	CanShoot = false
	WeaponCooldown.start()
	var BulletInstance := BulletScene.instantiate()
	BulletInstance.rotation = GunSprite.global_rotation
	BulletInstance.Direction = Vector2.from_angle(GunSprite.rotation)
	BulletAndExplosionCont.add_child(BulletInstance)
	BulletInstance.global_position = GunSprite.global_position


func ApplyForce(Force: Vector2) -> void:
	velocity += Force * get_physics_process_delta_time()


func OnShootCooldownEnd():
	CanShoot = true


func OnCanBeOkayCooldownEnd():
	CanBeOkay = true


func Retry():
	LeftRaycast.enabled = false
	RightRaycast.enabled = false
	AnimatedSprite.visible = true
	GunSprite.visible = true
	StunAnimation.visible = false
	AnimatedSprite.play("Idle")
	global_position.y -= 18
	Collision.global_rotation = 0
	IsStunned = false
	if GLOBAL.CurrentCheckpoint > 0:
		for Checkpoint in CheckpointContainer.get_children():
			if Checkpoint.name == str(GLOBAL.CurrentCheckpoint):
				global_position = Checkpoint.global_position
	else:
		global_position = PositionMark.global_position


func GetStunned():
	StunLeftGround = false
	LeftRaycast.enabled = true
	RightRaycast.enabled = true
	AnimatedSprite.visible = false
	GunSprite.visible = false
	StunAnimation.visible = true
	CanBeOkayCooldown.stop()
	CanBeOkay = false
	Collision.global_rotation = PI / 2
	IsStunned = true
	if velocity.x < 0:
		StunAnimation.flip_h = true
	else:
		StunAnimation.flip_h = false


func LetPlayerPlay(YesOrNo: bool):
	CanMove = YesOrNo
	CanShoot = YesOrNo
