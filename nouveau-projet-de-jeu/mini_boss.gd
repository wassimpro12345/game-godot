extends CharacterBody2D



var direction = -1
var speed = 100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	await get_tree().process_frame
	if global.player:
		add_collision_exception_with(global.player)
		global.player.add_collision_exception_with(self)
		$RayCast2D.add_exception(global.player)
func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	
	if is_on_wall() or is_on_floor() and not $RayCast2D.is_colliding():
		$RayCast2D.position.x *= -1
		direction *= -1
		$boss.flip_h = not $boss.flip_h
		
	
	velocity.x = direction*speed
	
	move_and_slide()
	
	



func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
