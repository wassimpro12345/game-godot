extends Area2D




func _on_body_entered(body):
	if body is CharacterBody2D:
		global.score += 1
		queue_free()
