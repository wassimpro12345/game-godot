
extends CharacterBody2D

var score = 0
const speed = 300
const jump = -400
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	global.player = self


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity*delta
	
	elif Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump
		
	var direction = Input.get_axis("Left","Right")
	
	if direction:
		velocity.x = direction*speed
	else:
		velocity.x = move_toward(velocity.x,0,speed)
		
		
		
		
	move_and_slide()
	
	
	
