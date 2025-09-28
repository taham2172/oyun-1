extends Area2D

# Yıldızın değeri (kaç puan)
@export var star_value: int = 1

# Toplama efektleri
@export var collection_sound: AudioStream
@export var rotate_speed: float = 50.0

func _ready():
	# Player ile temas ettiğinde çalışacak
	body_entered.connect(_on_body_entered)
	
	# Yıldızı "star" grubuna ekle
	add_to_group("star")

func _process(delta):
	# Yıldızı sürekli döndür (görsel efekt)
	rotation_degrees += rotate_speed * delta

func _on_body_entered(body):
	# Player yıldıza dokundu mu?
	if body.is_in_group("player"):
		collect_star()

func collect_star():
	# Ses efekti çal (eğer varsa)
	if collection_sound:
		# Ses çalmak için AudioStreamPlayer2D gerekli
		pass
	
	# GameManager'a yıldız toplandığını bildir
	if GameManager.has_method("add_stars"):
		GameManager.add_stars(star_value)
	
	# Toplama animasyonu (büyüyerek kaybol)
	var tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector2(1.5, 1.5), 0.2)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.2)
	
	# Animasyon bitince yıldızı sil
	tween.tween_callback(queue_free)
