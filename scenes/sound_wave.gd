extends Area2D

var direction = Vector2.RIGHT
@export var speed: float = 450
@export var damage: float = 10

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	get_tree().create_timer(2).timeout.connect(queue_free)
	



func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
	queue_free()

func _physics_process(delta: float) -> void:
	position += direction *speed *delta
