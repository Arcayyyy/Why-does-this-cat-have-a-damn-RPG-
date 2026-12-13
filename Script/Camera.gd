extends Camera2D

var MaxShake := 0.7
var ShakeFade := 3.0
var ShakeStrengh := 0.0


func ShakeCamera() -> void:
	ShakeStrengh = MaxShake


func _process(delta: float) -> void:
	if ShakeStrengh > 0:
		ShakeStrengh = lerp(ShakeStrengh, 0.0, ShakeFade * delta)
		offset = Vector2(randf_range(-ShakeStrengh, ShakeStrengh), randf_range(-ShakeStrengh, ShakeStrengh))
