extends Area2D

@onready var AnimPL := $AnimationPlayer
@export_range(0.0, 1.0) var EdgeStrength := 0.3
@onready var DisappearingTimer :Timer = $TimeBeforeDisappearing
@onready var Shape: CollisionShape2D = $CollisionShape2D
@onready var Player
@export var MaxForce := 3000.0

func _ready() -> void:
	SP.PlaySound("Explosion", 0, 1.0, 1.2)
	await get_tree().process_frame
	AnimPL.play("Explosion")
	DisappearingTimer.connect("timeout", Callable(self, "DisappearingCooldown"))
	DisappearingTimer.start()
	Player = get_node("/root/Level/Player")


func _physics_process(_delta: float) -> void:
	if is_instance_valid(Shape):
		Player.Camera.ShakeCamera()
		var Radius: float = Shape.shape.radius
		for Body in get_overlapping_bodies():
			if Body is PlayerClass:
				Body.GetStunned()
				var Offset: Vector2 = (Body.global_position + Vector2(0, -55)) - global_position
				var Distance := Offset.length()
				if Distance == 0.0:
					continue
				var RawDirection := Offset / Distance
				var Direction := RawDirection
				Direction.x *= 2.0
				Direction = Direction.normalized()
				var Proximity := clampf(Distance / Radius, 0.0, 1.0)
				var Strength := lerpf(1.0, 0.3, Proximity)
				Body.ApplyForce(Direction * MaxForce * Strength)
				var UpAlignment := RawDirection.dot(Vector2.UP)
				if UpAlignment > 0.8 && Proximity < 0.5:
					var Alignment := inverse_lerp(0.8, 1.0, UpAlignment)
					var Falloff := 1.0 - (Proximity/0.5)
					Body.ApplyForce(Vector2.UP * 2000.0 * Alignment * Falloff)


func DisappearingCooldown():
	if is_instance_valid(Shape):
		Shape.queue_free()
