extends Node

@export var level: int = 1
signal  level_changed(new_level: int)
signal camera_shake
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("amp_up"):
		level = clampi(level + 1, 1, 11)
		level_changed.emit(level)
		camera_shake.emit()
		print(level)
	elif event.is_action_pressed("amp_down"):
		level = clampi(level - 1, 1, 11)
		level_changed.emit(level)
		print(level)


func Ratio()-> float:
	return (level-1) /10.0

func fireCooldown() -> float:
	return lerpf(0.8,0.12,Ratio())
	
func damageMulti() ->float:
	return lerpf(1.0,3.0, Ratio())
	
func enemy_healthMulti() ->float:
	return lerpf(1.0, 4.0, Ratio())

func enemy_speedMulti() ->float:
	return lerpf(1,1.1,Ratio())
	
func xp_multi() -> float:
	return lerpf(1,4,Ratio())
