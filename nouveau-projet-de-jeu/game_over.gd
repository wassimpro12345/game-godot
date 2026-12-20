extends Control


func _process(delta):
	if Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://start.tscn")
		global.life = 3
		
	
	
	
