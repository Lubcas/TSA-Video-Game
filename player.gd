extends Node2D

# Export speed to the Inspector for easy tweaking
@export var speed : float = 400

func _process(delta):
	# Get horizontal input direction (-1 for left, 1 for right, 0 for none)
	var direction := Input.get_action_strength("move_right") - Input.get_action_strength("move_left")

	# Update the player's position
	position.x += direction * speed * delta

	# Optional: Keep the player within screen boundaries (you'll need to define screen limits)
	position.x = clamp(position.x, 0, get_viewport_rect().size.x)
