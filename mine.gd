extends Area2D

# Mayın ayarları
@export var mine_color: Color = Color.RED
@export var explosion_scale: Vector2 = Vector2(1.5, 1.5)
@export var explosion_time: float = 0.2
@export var game_over_scene: String = "res://GameOver.tscn"

func _ready():
	# Player ile temas ettiğinde çalışacak
	body_entered.connect(_on_body_entered)
	
	# Mayını "mine" grubuna ekle
	add_to_group("mine")
	
	# Mayın rengini ayarla (Sprite varsa)
	if has_node("Sprite2D"):
		$Sprite2D.modulate = mine_color

func _on_body_entered(body):
	if body.is_in_group("player"):
		print("💥 Mayına çarpıldı → GameOver!")
		
		# Patlama animasyonu
		explode()
		
		# Kısa bekleme sonrası GameOver sahnesine geç
		get_tree().create_timer(explosion_time).timeout.connect(
			Callable(self, "_go_to_game_over")
		)

func _go_to_game_over():
	get_tree().change_scene_to_file(game_over_scene)

# Patlama animasyonu
func explode():
	if has_node("Sprite2D"):
		var tween = create_tween()
		tween.parallel().tween_property(self, "scale", explosion_scale, explosion_time)
		tween.parallel().tween_property(self, "modulate:a", 0.0, explosion_time)
		tween.tween_callback(queue_free)
	else:
		queue_free()
