extends Node2D

const base_damage: float = 10
const range: float = 250.0
@export var soundwave_scene :PackedScene
var cooldown: float = 0.0


func _process(delta: float) -> void:
	cooldown -= delta
	if cooldown >0.0:
		return
	var target = nearest_ememy()
	if target == null:
		return
	cooldown = Amp.fireCooldown()
	_shoot(target)



func nearest_ememy() ->Node2D:
	var best: Node2D = null
	var best_dist = range * range
	for e in get_tree().get_nodes_in_group("enemies"):
		var d = global_position.distance_squared_to(e.global_position)
		if d < best_dist:
			best_dist = d
			best = e
	return best

func _shoot(target:Node2D) -> void:
	var wave = soundwave_scene.instantiate()
	wave.damage = base_damage *Amp.damageMulti()
	wave.direction = (target.global_position- global_position).normalized()
	get_tree().current_scene.add_child(wave)
	wave.global_position = global_position
