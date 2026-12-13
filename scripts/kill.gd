extends Area2D

@onready var respawn_reset: Timer = $respawn_reset

func _on_body_entered(body):
	if body.name == "player":
		print ("death")
		$respawn_reset.start()
		Engine.time_scale=.7
		body.get_node("blob").queue_free() 
	
	


func _on_respawn_reset_timeout() -> void:
	Engine.time_scale=1
	get_tree().reload_current_scene()
