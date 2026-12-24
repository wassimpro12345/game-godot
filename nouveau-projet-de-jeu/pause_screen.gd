extends Control


func _ready() -> void:
	self.hide()

func _physics_process(delta: float) -> void:
	if get_tree().paused == true:
		self.show()
	elif get_tree().paused == false:
		self.hide()

func _on_texture_button_pressed() -> void:
	get_tree().paused = false
	self.hide()

func _on_texture_button_2_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://start.tscn")
	global.life = 3
	global.diamond = 0
	global.score = 0
