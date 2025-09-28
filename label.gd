extends Label

func _ready():
	text = "💥 Oyun Bitti! 💥\n\nYeniden başlamak için [Enter]"
	horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vertical_alignment = VERTICAL_ALIGNMENT_CENTER

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://Main.tscn")  # Ana oyunun sahnesi
