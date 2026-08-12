extends Area2D
@export var speed = 200
var screen_size
var posicao_inicial = Vector2(640, 690)
signal pontua
func _ready():
	screen_size = get_viewport_rect().size
	
func _process(delta):
	
	var velocity = Vector2()
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 1
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1
	if Input.is_action_pressed("ui_right"):
		velocity.x +=1
	if Input.is_action_pressed("ui_left"):
		velocity.x -=1
		
	velocity = velocity.normalized() * speed
	if velocity.length() > 0:
		$beury.play()
	else:
		$beury.stop()
		
	if velocity.y > 0:
		$beury.play("baixo")
	elif velocity.y < 0:
		$beury.play("cima")
	elif velocity.x > 0:
		$beury.play("direita")
	elif velocity.x < 0:
		$beury.play("esquerda")
	else:
		$beury.stop()
		
	position += velocity * delta
	position.y = clamp(position.y, 0, screen_size.y)
	
func _on_Player_body_entered(body):
	print("Colidiu com: ", body.name)
	if body.is_in_group("linhadechegada"):
		emit_signal("pontua")
	else:
		print("colidiu com obstáculo")
		$audicocolisao.play(0.37)
	position = posicao_inicial
