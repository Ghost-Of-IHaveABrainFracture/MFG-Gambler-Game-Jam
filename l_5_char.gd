extends CharacterBody2D


const SPEED = 125.0
const JUMP_VELOCITY = -300.0
const DASH_Velo = 350
const pushoff = 500
const bounce =-550

var dashing = false
var CDash= true
var jumps = 2
var multi =1
var add=50
var times =1


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var sped_up: Timer = $"speed-up"

func _ready() -> void:
	$"speed-up".start()
	print ("start")


func _physics_process(delta: float) -> void: #this is movement and animation code
	#bloop bleep add animations
	if (velocity.x>500 or velocity.x<-500) and velocity.y == 0:
		animated_sprite_2d.animation = "Dash"
	elif (velocity.x>0 or velocity.x<0) and velocity.y == 0:
		animated_sprite_2d.animation = "Dash"
	
	elif Input.is_action_just_released("ui_up") and dashing==false:
			animated_sprite_2d.animation = "jump"
			print("jump")
	elif velocity.y>0 and dashing==false:
			animated_sprite_2d.animation = "falling" 
	else:
			animated_sprite_2d.animation = "Idle"

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_up"): 
		if is_on_floor() or is_on_wall_only():
			jumps=2
		if jumps==2:
			velocity.y = JUMP_VELOCITY*times
		elif jumps==1:
			velocity.y = (.85)*JUMP_VELOCITY*times
		jumps -=1
		if is_on_wall() and Input.is_action_pressed("ui_right"):
			velocity.y= .9*JUMP_VELOCITY
			print ("right")
		if is_on_wall() and Input.is_action_pressed("ui_left"):
			velocity.y= .9*JUMP_VELOCITY
		
	if Input.is_action_just_pressed("Dash") and CDash == true:
		dashing= true
		$"Dash time".start()
		$"Dash Cooldown".start()
		
	var dir:Vector2 =Vector2(
			Input.get_axis("ui_left","ui_right"), Input.get_axis("ui_up","ui_down")
		).normalized()	
		
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
			if dashing:
				velocity = dir * DASH_Velo*multi
				animated_sprite_2d.animation = "Dash"
				if is_on_floor():
					velocity.x = direction*DASH_Velo*multi*1.5
			else:
				velocity.x = direction *SPEED*times*1.5
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if Input.is_action_just_pressed("Reset"):
		get_tree().reload_current_scene()
	# code below is to flip axis when moving
	if direction == 1:
		animated_sprite_2d.flip_h = false
	elif direction ==-1:
		animated_sprite_2d.flip_h = true
		
	#dash cooldowns n stuff

	
	
	
		
func Bounce():
	velocity.y=bounce

func multii():
	multi +=.2





	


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
		
		


func _on_speedup_timeout() -> void:
		times +=.2
		print("works")
