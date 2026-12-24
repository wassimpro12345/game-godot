extends Control


func _physics_process(delta):
	
	if Input.is_action_just_pressed("entre"):
		get_tree().change_scene_to_file("res://start.tscn")
		global.score = 0
		global.life = 3
		global.diamond = 0
