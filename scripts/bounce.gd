extends Area2D
const velo=300


func _on_body_entered(body):
	if body.name =="player":
		print ("contact")
		
		
		
