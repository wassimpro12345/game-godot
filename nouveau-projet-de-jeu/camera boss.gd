extends Area2D


@onready var camera_boss : Camera2D = $"../Camera2D"



func _on_body_entered(body):
	if body.name == "CharacterBody2D":
		camera_boss.make_current()
		
