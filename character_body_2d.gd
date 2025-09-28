extends CharacterBody2D

# Hareket değişkenleri
var gravity = 400.0
var jump_impulse = -300.0
var max_fall_speed = 500.0
var movement_speed = 200.0  # Tüm yönler için hareket hızı

# Tilt ayarları
var max_tilt_up = -0.2
var max_tilt_down = 0.2
var tilt_speed = 5.0

# Sprite kontrolü için
@onready var sprite = $Sprite2D  # Sprite2D node'unuzun adını buraya yazın

func _ready():
	add_to_group("player")

func _physics_process(delta):
	# --- KALKAN KONTROLü ---
	if Input.is_key_pressed(KEY_G):
		if GameManager and GameManager.has_method("activate_shield"):
			GameManager.activate_shield()
	
	# --- WASD HAREKET KONTROLÜ ---
	var input_vector = Vector2.ZERO
	
	# Hareket inputlarını al
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):  # D tuşu
		input_vector.x += 1
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):   # A tuşu
		input_vector.x -= 1
		# A tuşuna basıldığında sprite'ı ters çevir
		if sprite:
			sprite.flip_h = true
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):     # W tuşu
		input_vector.y -= 1
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):   # S tuşu
		input_vector.y += 1
	
	# D tuşuna basıldığında sprite'ı normale çevir
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		if sprite:
			sprite.flip_h = false
	
	# Input vektörünü normalize et (çapraz hareket çok hızlı olmasın)
	if input_vector.length() > 0:
		input_vector = input_vector.normalized()
		velocity.x = input_vector.x * movement_speed
		velocity.y = input_vector.y * movement_speed
	else:
		# Hiç tuşa basılmıyorsa yer çekimi uygula
		velocity.y += gravity * delta
		velocity.x = lerp(velocity.x, 0.0, delta * 5.0)  # Yatay hareketi yavaş yavaş durdur
	
	# Hızı sınırla
	velocity.y = clamp(velocity.y, jump_impulse, max_fall_speed)
	
	# Hareketi uygula
	move_and_slide()
	
	# --- TİLT HESAPLAMA ---
	# Dikey hareket yönüne göre karakteri eğ
	var velocity_tilt = lerp(max_tilt_down, max_tilt_up, remap(velocity.y, max_fall_speed, jump_impulse, 0, 1))
	velocity_tilt = clamp(velocity_tilt, max_tilt_up, max_tilt_down)
	
	# Smooth tilt uygula
	rotation = lerp(rotation, velocity_tilt, delta * tilt_speed)


func _on_star_9_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
