extends Area2D
@onready var bleh_2: Timer = $"../bleh 2"


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		print ("chud")
		$"../bleh 2".start()
		Engine.time_scale=.7
		body.get_node("blob").queue_free() 
	


func _on_bleh_2_timeout() -> void:
	Engine.time_scale=1
	get_tree().reload_current_scene()
