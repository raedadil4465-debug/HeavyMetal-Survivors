extends CharacterBody2D
signal player_died
var speed: float =150
var dead: bool = false
var health:float=100:
	set(Value):
		health= Value
		%Health.value = Value

func _ready() -> void:
	print(Amp.level)

func _physics_process(delta: float) -> void:
	velocity = Input.get_vector("left","right","up","down") *speed
	move_and_slide()


func _on_self_damage_body_entered(body: Node2D) -> void:
	take_damage(body.damage)
	if health <=0:
		_die()
func take_damage(amount):
	health -=amount
	print(amount)


func _on_timer_timeout() -> void:
	%Collision.set_deferred("disabled",true)
	%Collision.set_deferred("disabled",false)

func _die() ->void:
	if dead:
		return
	dead = true
	player_died.emit()
