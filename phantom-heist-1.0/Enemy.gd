extends CharacterBody2D

var speed = 100
var direction = 1  # Positive or negative direction for movement

func _physics_process(delta: float) -> void:
	if is_on_wall():
		direction *= -1  # Reverse direction on collision with a wall
		$Sprite2D.flip_h = not $Sprite2D.flip_h
	
	# Update the built-in velocity property
	velocity.x = speed * direction

	# Move the character using the built-in velocity property
	move_and_slide()
