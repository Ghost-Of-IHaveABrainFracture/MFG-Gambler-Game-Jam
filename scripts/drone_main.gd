extends Node2D
var death=false
@onready var ani: AnimatedSprite2D = $AnimatedSprite2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if death==true:
		position.y -= -30*delta
	
	


func _on_drone_bounce_body_entered(body: Node2D) -> void:
	if body.name == "player":
		ani.self_modulate=Color(.6,.6,.6)
		$falling.start()
		death=true
		body.multii()

func _on_falling_timeout() -> void:
	queue_free()
	
