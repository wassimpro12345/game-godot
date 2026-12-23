extends TextureButton


func _ready():
	$'../chapter1'.hide()


func _on_pressed() -> void:
	$'../chapter1'.show()


func _on_texture_button_pressed() -> void:
	pass # Replace with function body.
