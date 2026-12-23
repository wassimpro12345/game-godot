extends Area2D





func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		body.global_position = global.spawn
		body.velocity = Vector2.ZERO
		global.life -= 1
		
