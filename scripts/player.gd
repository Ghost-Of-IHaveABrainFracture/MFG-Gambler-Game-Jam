extends CharacterBody2D


const SPEED = 125.0
const JUMP_VELOCITY = -350.0
const DASH_Velo = 350

var dashing = false
var CDash= true


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D




func _physics_process(delta: float) -> void: #this is movement and animation code
	#bloop bleep add animations
	if velocity.x>0 or velocity.x<0:
		animated_sprite_2d.animation = "Run"
	else:
		animated_sprite_2d.animation = "Idle"
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	

	
	if Input.is_action_just_pressed("Dash") and CDash == true:
		dashing= true
		$"Dash time".start()
		$"Dash Cooldown".start()
		
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
			if dashing:
				velocity.x = direction * DASH_Velo
			else:
				velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	

	# code below is to flip axis when moving
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction ==-1:
		animated_sprite_2d.flip_h = true
func _on_dash_time_timeout() -> void:
	dashing=false
	CDash=false
	
	if CDash==true:
		print("true")
	else:
		print("false")
	
func _on_dash_cooldown_timeout() -> void:
	CDash=true
	
	if CDash==true:
		print("true")
	else:
		print("false")
