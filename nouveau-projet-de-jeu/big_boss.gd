extends CharacterBody2D


var direction = -1
var speed = 100
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	$boss.show()
	$"boss angry".hide()
	$"boss very angry".hide()
	await get_tree().process_frame
	if global.player:
		add_collision_exception_with(global.player)
		global.player.add_collision_exception_with(self)
func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	
	
	
	if $RayCast2D.is_colliding() and $RayCast2D.get_collider() == global.player :
		if global.diamond <= 1:
			speed = 400
			$boss.show()
			$"boss angry".hide()
			$"boss very angry".hide()
			
		elif global.diamond == 2:
			speed = 700
			$boss.hide()
			$"boss angry".show()
			$"boss very angry".hide()
			
		elif global.diamond == 3:
			speed = 700
			$boss.hide()
			$"boss angry".show()
			$"boss very angry".hide()
			
		elif global.diamond >= 4:
			speed = 1000
			$boss.hide()
			$"boss angry".hide()
			$"boss very angry".show()
			
			
		
		
	else :
		speed = 100
		$boss.show()
		$"boss angry".hide()
		$"boss very angry".hide()
		
	
		
	
	
	if is_on_wall():
		direction *= -1
		$boss.flip_h = not $boss.flip_h
		$"boss angry".flip_h = not $"boss angry".flip_h
		$"boss very angry".flip_h = not $"boss very angry".flip_h
		$RayCast2D.target_position *= -1
		
		
	if global.diamond == 5:
		queue_free()
		
	
	
	velocity.x = direction*speed
	
	move_and_slide()
