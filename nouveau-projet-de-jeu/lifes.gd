extends Label



func _process(delta):
	text = str(global.life)
	if global.life <= 0:
		get_tree().change_scene_to_file("res://game over.tscn")
