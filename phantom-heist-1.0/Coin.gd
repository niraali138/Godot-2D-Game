extends Area2D



func _on_body_entered(body):
	if body.name == "Player":
		$CoinCollected.play()
		
		


func _on_CoinCollected_finished() -> void:
	queue_free()
