extends Sprite2D


func _ready():
	hide()
	$Area2D.set_deferred("monitoring",false)
func _physics_process(delta):
	if global.diamond == 5:
		show()
		$Area2D.set_deferred("monitoring",true)
