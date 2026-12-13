extends Camera2D

var last_level: int =1
var shake_strength: float =8.0
var shake_time = 0.0



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Amp.level > last_level:
		shake_time = 0.2
	last_level = Amp.level
	if shake_time>0.0:
		shake_time-=delta
		offset = Vector2(randf_range(-shake_strength, shake_strength),
		randf_range(-shake_strength, shake_strength))
	else:
		offset = Vector2.ZERO
