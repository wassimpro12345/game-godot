extends TextureButton





func _on_pressed():
	get_tree().paused = true
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("exit"):
		get_tree().paused = true
