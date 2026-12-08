extends Node2D

@export var player: CharacterBody2D
@export var enemy: PackedScene
@export var enemy_types: Array[Enemy]


var distance : float =600
var minute: int:
	set(Value):
		minute= Value
		%Minute.text = str(Value)
var second: int:
	set(Value):
		second= Value
		if second >= 60:
			second -=60
			minute+=1
		%Second.text = str(second)

func spawn(pos: Vector2):
	var enemy_instance = enemy.instantiate()
	
	enemy_instance.type= enemy_types[min(minute,enemy_types.size()-1)]
	enemy_instance.position = pos
	enemy_instance.player_Ref = player
	get_tree().current_scene.add_child(enemy_instance)

func get_random_position() -> Vector2:
	return player.position +distance *Vector2.RIGHT.rotated(randf_range(0,2*PI))


func amount(number:int=1):
	for i in range(number):
		spawn(get_random_position())


func _on_timer_timeout() -> void:
	second+=1
	amount(second%10)


func _on_pattern_timeout() -> void:
	for i in range(75):
		spawn(get_random_position())
