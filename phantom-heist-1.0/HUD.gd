extends Control

func _read():
	$Label.text = "SCORE: " + String(Global.score)
