extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.name == "l5 char":
		Engine.time_scale=.3


func _on_body_exited(body: Node2D) -> void:
	if body.name == "l5 char":
		Engine.time_scale=1
