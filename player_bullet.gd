extends Area2D

@export var speed: float = 200

func _physics_process(delta: float) -> void:
	position.y -= speed * delta
	if position.y < -10:
		queue_free()
