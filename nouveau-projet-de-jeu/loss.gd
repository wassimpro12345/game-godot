extends Area2D





func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		get_tree().reload_current_scene()
		global.score = 0
		global.life -= 1
