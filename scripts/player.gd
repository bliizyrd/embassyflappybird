extends CharacterBody2D

signal died

const GRAVITY = 1500.0
#how strong gravity pulls flappy bird down

const FLAP_STRENGTH = -500
#how strongly he flaps his wings

var started = false
#wait until input meaning player is ready

var alive = true
var speed = 250.0

func _physics_process(delta: float) -> void:
	if not alive:
		return #if dead, dont do anything at all
		

	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		started = true
		$jumpsound.play()
		
	if not started:
		return

	velocity.x = speed
	velocity.y += GRAVITY * delta #gravity adds to downward force every frame 
	move_and_slide()
	

	$playertexture.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)
	#adds tilt to sprite when going up/down

	if get_slide_collision_count()>0:
		die()#move and slide keeps count of everything player bumped into this frame
		#and if the number isnt zero, he hit something

func die() -> void:
	alive = false
	died.emit()
	
