extends Node

# Yıldız sayacı
var stars_collected: int = 0
var total_stars_in_level: int = 0

# Kalkan sistemi
var shield_active: bool = false
var shield_duration: float = 3.0
var shield_cost: int = 5
var shield_timer: float = 0.0

# UI referansı
var stars_label: Label

# Signaller
signal stars_changed(new_count)
signal all_stars_collected
signal shield_activated
signal shield_deactivated

func _ready():
	print("GameManager hazır. Toplam yıldız: ", stars_collected)

func _process(delta):
	# Kalkan timer'ını güncelle
	if shield_active:
		shield_timer -= delta
		if shield_timer <= 0:
			deactivate_shield()

# Yıldız topla
func add_stars(amount: int = 1):
	stars_collected += amount
	print("Yıldız toplandı! Toplam: ", stars_collected)
	
	# Signal gönder
	stars_changed.emit(stars_collected)
	
	# UI'ı güncelle
	update_stars_ui()
	
	# Tüm yıldızlar toplandı mı kontrol et
	if stars_collected >= total_stars_in_level and total_stars_in_level > 0:
		all_stars_collected.emit()
		print("Tüm yıldızlar toplandı!")

# UI'ı güncelle
func update_stars_ui():
	if stars_label:
		stars_label.text = "⭐ " + str(stars_collected)
		print("UI güncellendi: ", stars_label.text)

# UI Label'ı bağla
func connect_stars_ui(label: Label):
	stars_label = label
	print("UI Label bağlandı: ", label)
	update_stars_ui()

# Mevcut yıldız sayısını al
func get_stars() -> int:
	return stars_collected

# Yıldızları sıfırla
func reset_stars():
	stars_collected = 0
	update_stars_ui()

# Kalkan sistemi fonksiyonları
func activate_shield() -> bool:
	if stars_collected >= shield_cost and not shield_active:
		# Yıldızları harca
		add_stars(-shield_cost)
		
		# Kalkanı aktif et
		shield_active = true
		shield_timer = shield_duration
		
		print("Kalkan aktif! ", shield_duration, " saniye sürecek")
		shield_activated.emit()
		return true
	else:
		if shield_active:
			print("Kalkan zaten aktif!")
		else:
			print("Yetersiz yıldız! (", stars_collected, "/", shield_cost, ")")
		return false

func deactivate_shield():
	if shield_active:
		shield_active = false
		shield_timer = 0.0
		print("Kalkan süresi bitti!")
		shield_deactivated.emit()

func is_shield_active() -> bool:
	return shield_active

func get_shield_remaining_time() -> float:
	return shield_timer if shield_active else 0.0


func _on_star_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_star_body_exited(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
