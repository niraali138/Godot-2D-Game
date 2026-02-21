extends CharacterBody2D

var speed = 200  # Movement speed

func _physics_process(_delta):
	# Update velocity based on input
	velocity = Vector2()  # Use the built-in velocity property
	if Input.is_action_pressed("ui_right"):
		velocity.x = 1
	if Input.is_action_pressed("ui_left"):
		velocity.x = -1
	if Input.is_action_pressed("ui_down"):
		velocity.y = 1
	if Input.is_action_pressed("ui_up"):
		velocity.y = -1

	# Normalize and scale the velocity for consistent movement
	if velocity != Vector2.ZERO:
		velocity = velocity.normalized() * speed

	# Apply movement using move_and_slide()
	move_and_slide()


func _on_Player_screen_exited() -> void:
	
	get_tree().change_scene_to_file("res://Level2.tscn")
