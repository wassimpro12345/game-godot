
extends TextureButton


func _on_pressed() -> void:
	get_tree().paused = false


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("entre"):
		get_tree().paused = false
	
