extends CharacterBody2D
var health: float= 10
var speed: float =75
var direction:Vector2
var damage: float
var knockback: Vector2


@export var player_Ref:CharacterBody2D
func _ready() -> void:
	add_to_group("enemies")

func _physics_process(delta: float) -> void:
	velocity = (player_Ref.position - position).normalized() *speed
	knockback = knockback.move_toward(Vector2.ZERO, 1)
	velocity +=knockback
	var collider= move_and_collide(velocity*delta)
	if collider:
		collider.get_collider().knockback= (collider.get_collider().global_position- global_position).normalized() *50
var type: Enemy:
	set(value):
		type = value
		$Sprite2D.texture = value.texture
		damage=value.damage
		health = value.health *Amp.enemy_healthMulti()
		speed =speed *Amp.enemy_speedMulti()

func take_damage(amount:float) -> void:
	health -=amount
	if health <=0:
		queue_free()
