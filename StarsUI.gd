extends Control

@onready var stars_label: Label = $StarsLabel

func _ready():
	# GameManager ile bağlantı kur
	GameManager.connect_stars_ui(stars_label)
	
	# GameManager'ın signal'larını dinle
	GameManager.stars_changed.connect(_on_stars_changed)
	GameManager.all_stars_collected.connect(_on_all_stars_collected)
	
	# Başlangıç değerini ayarla
	GameManager.update_stars_ui()

func _on_stars_changed(new_count: int):
	# Yıldız sayısı değiştiğinde animasyon yapabilirsiniz
	var tween = create_tween()
	tween.tween_property(stars_label, "scale", Vector2(1.2, 1.2), 0.1)
	tween.tween_property(stars_label, "scale", Vector2(1.0, 1.0), 0.1)

func _on_all_stars_collected():
	# Tüm yıldızlar toplandığında özel efekt
	var tween = create_tween()
	tween.tween_property(stars_label, "modulate", Color.GOLD, 0.3)
	tween.tween_property(stars_label, "modulate", Color.WHITE, 0.3)
