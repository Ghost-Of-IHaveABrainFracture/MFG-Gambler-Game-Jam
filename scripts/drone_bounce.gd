extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		print("drone")
		body.Bounce()
	elif body.name == "l5 char":
		print("drone")
		body.Bounce()
