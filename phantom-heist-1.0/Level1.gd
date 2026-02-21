extends Node2D

func _on_key_body_entered(body: Node2D) -> void:
	if body:  # Add the condition to check for 'body'
		$Door/AnimationPlayer.play("Slidedown")
		$Key/AudioStreamPlayer2D.play()
