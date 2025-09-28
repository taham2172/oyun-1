extends CanvasLayer

@onready var stars_label: Label = $StarsUI/StartsLabel  # Path düzeltildi
@onready var shield_label: Label = $StarsUI/ShieldLabel  # Yeni shield label

func _ready():
	print("UI başladı!")
	print("Node yapısını kontrol ediyor...")
	
	# Çocuk node'ları listele
	for child in get_children():
		print("CanvasLayer çocuğu: ", child.name)
		for grandchild in child.get_children():
			print("  Alt çocuk: ", grandchild.name, " - Türü: ", grandchild.get_class())
	
	# CanvasLayer'ı kamerayla sabit yapmak için
	layer = 10  # UI'ın her zaman en üstte olması için
	
	# Manuel path ile dene
	if stars_label == null:
		print("@onready ile bulunamadı, manuel deneniyor...")
		stars_label = get_node_or_null("StarsUI/StartsLabel")
		
	if stars_label == null:
		print("StartsLabel bulunamadı, alternatif pathler deneniyor...")
		# Alternatif pathler
		stars_label = get_node_or_null("Control/Label")
		if stars_label == null:
			stars_label = get_node_or_null("StarsUI/Label")
			if stars_label == null:
				# Son çare: recursive arama
				stars_label = find_child("*Label*", true, false)
	
	# Shield label'ı bul
	if shield_label == null:
		shield_label = get_node_or_null("StarsUI/ShieldLabel")
		if shield_label == null:
			shield_label = find_child("*Shield*", true, false)
	
	# Başlangıç değeri
	if stars_label:
		stars_label.text = "⭐ 0"
		
		# Label'ı sol üst köşeye sabitle
		stars_label.anchor_left = 0.0
		stars_label.anchor_top = 0.0
		stars_label.anchor_right = 0.0
		stars_label.anchor_bottom = 0.0
		
		stars_label.offset_left = 20
		stars_label.offset_top = 20
		
		print("Label bulundu ve sol üst köşeye sabitlendi!")
	else:
		print("HATA: Hiçbir yöntemle Label bulunamadı!")
	
	# Shield label ayarları
	if shield_label:
		shield_label.offset_left = 20
		shield_label.offset_top = 50
		shield_label.text = ""
		print("Shield label bulundu!")
	
	# GameManager signallarını dinle
	GameManager.shield_activated.connect(_on_shield_activated)
	GameManager.shield_deactivated.connect(_on_shield_deactivated)

func _process(delta):
	# Her frame GameManager'dan yıldız sayısını al
	if stars_label and GameManager:
		var current_stars = GameManager.get_stars()
		stars_label.text = "⭐ " + str(current_stars)
	
	# Kalkan durumunu güncelle
	if shield_label and GameManager:
		if GameManager.is_shield_active():
			var remaining = GameManager.get_shield_remaining_time()
			shield_label.text = "🛡️ " + str(int(remaining + 1))
		else:
			shield_label.text = ""

func _on_shield_activated():
	print("Kalkan UI aktif!")

func _on_shield_deactivated():
	print("Kalkan UI deaktif!")
