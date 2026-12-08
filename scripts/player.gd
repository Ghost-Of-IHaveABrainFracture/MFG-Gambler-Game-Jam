extends CharacterBody2D


const SPEED = 125.0
const JUMP_VELOCITY = -350.0
const Dash_STR: float=200.0
const Dash_TIME: float=0.12

var can_dash: bool=true
var on_dash: bool = false
var dash_dir: Vector2 = Vector2.RIGHT
var dash_time: float =0.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


	#dash code
func dash(delta: float) -> void: #actual dash code
		#psuedo code so ik what im doing
		#get vector thats normalised that shows what direction we're going
		#set our velo as the dash str and start the dash time timer
		#when timer = false or smthing stop the dash?
		#start cooldown timer, whist cooldown timer is running dash= false?
	var input_dir: Vector2=Vector2(
		Input.get_axis("ui_left","ui_right"),
		Input.get_axis("ui_up","ui_down")
		).normalized()
		
	if input_dir.x !=0:
		dash_dir.x=input_dir.x
	if can_dash and Input.is_action_just_pressed("Dash"):
		var final_dash_dir: Vector2 =dash_dir
		if input_dir.y !=0 and input_dir.x ==0:
			final_dash_dir.x =0
		final_dash_dir.y = input_dir.y
		
		can_dash=false
		on_dash= true
		dash_time=Dash_TIME
		velocity=final_dash_dir * Dash_STR
		
	if on_dash:
		dash_time -= delta
		if dash_time <=0.0:
			on_dash=false
			
		
		
		
		
		
		
		
		print ("dash")

	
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
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	

	# code below is to flip axis when moving
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction ==-1:
		animated_sprite_2d.flip_h = true
