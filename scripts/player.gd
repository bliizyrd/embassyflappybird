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
		

	if 
