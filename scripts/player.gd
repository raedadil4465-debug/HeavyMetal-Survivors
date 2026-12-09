extends CharacterBody2D
var speed: float =150
var health:float=100:
	set(Value):
		health= Value
		%Health.value = Value

var nearest_

func _physics_process(delta: float) -> void:
	velocity = Input.get_vector("left","right","up","down") *speed
	move_and_slide()


func _on_self_damage_body_entered(body: Node2D) -> void:
	take_damage(body.damage)
	if health <0:
		_die()
func take_damage(amount):
	health -=amount
	print(amount)


func _on_timer_timeout() -> void:
	%Collision.set_deferred("disabled",true)
	%Collision.set_deferred("disabled",false)

func _die() ->void:
	get_tree().reload_current_scene.call_deferred()
