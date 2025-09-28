extends Area2D

# Portal'ın hangi sahneye götüreceği
@export var target_scene: String = ""

func _ready():
	# Portal'a bir şey girdiğinde bu fonksiyon çalışacak
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# Giren karakter player group'unda mı kontrol et
	if body.is_in_group("player"):
		print("Player portala girdi! Sahne değişiyor...")
		# Sahneyi değiştir - eğer target_scene boşsa default olarak node_2d.tscn'e git
		var scene_path = target_scene if target_scene != "" else "res://game_managerss.tscn"
		get_tree().change_scene_to_file(scene_path)
