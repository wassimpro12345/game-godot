extends Area2D


var shop = false


func _ready():
	$'../Label6'.hide()
	$'../Label3'.hide()
	$'../E'.hide()
	$'../Label4'.hide()
	$'../Label5'.hide()
func _on_body_entered(body):
	if body.name == "CharacterBody2D":
		shop = true
		$"../Label3".show()
		$"../Label4".show()
		$"../E".show()
func _on_body_exited(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		shop = false
func _physics_process(delta: float) -> void:
	if shop and Input.is_action_just_pressed('E') :
		if global.score >= 10:
			global.score -= 10
			global.life += 1
			var tween1 = create_tween()
			$'../Label6'.modulate.a = 1.0
			$'../Label6'.show()
			tween1.tween_property($'../Label6','modulate:a',0.0,1.0)
			await tween1.finished
			$'../Label6'.hide()
		elif global.score < 10:
			var tween2 = create_tween()
			$"../Label5".modulate.a = 1.0
			$"../Label5".show()
			tween2.tween_property($"../Label5",'modulate:a',0.0,1.0)
			await tween2.finished
			$"../Label5".hide()
