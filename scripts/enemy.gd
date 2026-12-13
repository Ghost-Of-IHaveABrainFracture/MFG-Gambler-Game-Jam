extends Node2D
const speed = 50

var hp =2
@onready var left: RayCast2D = $left
@onready var right: RayCast2D = $right
@onready var ani: AnimatedSprite2D = $AnimatedSprite2D
@onready var player_right: RayCast2D = $"player right"
@onready var player_left: RayCast2D = $"player left"

var direction = 1
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if right.is_colliding() :
		direction=-1
	if left.is_colliding():
		direction=1
	if hp>1:
		position.x += speed * delta * direction
	if hp ==1:
		position.x += speed * delta * direction *3.5
	
	if direction == -1:
			ani.flip_h = false
	elif direction ==1:
			ani.flip_h = true
		


func _on_bounce_body_entered(body: Node2D) -> void:
	
	hp -=1
	
	if hp==1:
		ani.self_modulate= Color(1,.6,.6)
	elif hp==0:
		if body.name == "player":
			body.multii()
			queue_free()
	
	
		
