extends TextureButton


func _ready():
	$'../chapter1'.hide()
	$'../Label2'.hide()

func _on_pressed() -> void:
	$'../chapter1'.show()

func _on_texture_button_2_pressed() -> void:
	var tween = create_tween()
	$'../Label2'.show()
	$'../Label2'.modulate.a = 1.0
	tween.tween_property($'../Label2',"modulate:a",0.0,1.0)
	await tween.finished
	$'../Label2'.hide()
