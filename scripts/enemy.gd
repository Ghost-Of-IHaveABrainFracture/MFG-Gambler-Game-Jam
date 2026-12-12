extends Node2D
const speed = 50

@onready var left: RayCast2D = $left
@onready var right: RayCast2D = $right
@onready var ani: AnimatedSprite2D = $AnimatedSprite2D

var direction = 1
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if right.is_colliding():
		direction=-1
	if left.is_colliding():
		direction=1
	
	position.x += speed * delta * direction
	
	if direction == -1:
			ani.flip_h = false
	elif direction ==1:
			ani.flip_h = true
		
