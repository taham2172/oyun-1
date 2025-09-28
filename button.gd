extends Button

# Restart ayarları
@export var restart_current_scene_enabled: bool = true
@export var main_menu_scene: String = "res://main_menu.tscn"
@export var restart_type: String = "current"  # "current", "main_menu", "first_level"

func _ready():
	pressed.connect(_on_restart_pressed)
	if text == "":
		text = "🔄 Restart"

func _on_restart_pressed():
	print("Restart butonu basıldı!")
	match restart_type:
		"current":
			_restart_current_scene()
		"main_menu":
			_go_to_main_menu()
		"first_level":
			_go_to_first_level()
		_:
			_restart_current_scene()

# Mevcut sahneyi yeniden başlat
func _restart_current_scene():
	if restart_current_scene_enabled:
		print("Mevcut sahne yeniden başlatılıyor...")
		get_tree().reload_current_scene()

# Ana menüye git
func _go_to_main_menu():
	print("Ana menüye gidiliyor...")
	if main_menu_scene != "":
		get_tree().change_scene_to_file(main_menu_scene)
	else:
		print("HATA: Ana menü sahnesi ayarlanmamış!")

# İlk seviyeye git
func _go_to_first_level():
	print("İlk seviyeye gidiliyor...")
	var first_level = "res://main.tscn"
	get_tree().change_scene_to_file(first_level)
