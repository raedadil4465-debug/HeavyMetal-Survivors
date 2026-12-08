extends CharacterBody2D

var speed: float =75
var direction:Vector2
var damage: float
@export var player_Ref:CharacterBody2D
func _physics_process(delta: float) -> void:
	velocity = (player_Ref.position - position).normalized() *speed
	move_and_collide(velocity*delta)
var type: Enemy:
	set(value):
		type = value
		$Sprite2D.texture = value.texture
		damage=value.damage
