extends Node

const CENA_CARROS = preload("res://carros.tscn")

var pistas_rapidas_e_esq = [384]
var pistas_lentas_e_esq = [324, 544]
var pistas_rapidas_e_dir = [272, 488]
var pistas_lentas_e_dir = [160, 216, 438]

var score1 = 0
var score2 = 0
var tempo_restante = 120
var timer = null

var controle_jogador_1 = "ui_right"  
var controle_jogador_2 = "w"         
var jogador_2_ativo = false  

func _ready():
	if Global.modo_jogo == 2:
		controle_jogador_1 = "ui_right"  
		controle_jogador_2 = "w"         
		jogador_2_ativo = true  
		$player2.visible
		$HUD/placar2.visible = true
	else:
		$player2.visible = false  
		$HUD/placar2.visible = false
		
	$HUD/placar.text = str(score1)
	$HUD/mensagem.text = " "
	$HUD/botaoreiniciar.hide()
	$AudioTema.play()
	$HUD/temporest.text = "Tempo: " + str(tempo_restante)
	
	timer = Timer.new()
	timer.wait_time = 1.0  
	timer.autostart = true
	timer.one_shot = false 
	add_child(timer)
	timer.timeout.connect(_atualizar_tempo) 
	timer.start()
	
func _atualizar_tempo():
	if tempo_restante > 0:
		tempo_restante -= 1
		$HUD/temporest.text = "Tempo: " + str(tempo_restante)
	else:
		_on_timer_timeout()
		
func _on_timer_timeout():
	$HUD/mensagem.text = "Game Over! Tempo esgotado!"
	$HUD/botaoreiniciar.show()
	$TimerCarrosLentos.stop()
	$TimerCarrosRapidos.stop()
	$AudioTema.stop()
	$AudioDerrota.play()
	timer.stop() 
	
func _on_timer_carros_rapidos_timeout():
	if randi() % 3 == 0:  
		var novo_carro = CENA_CARROS.instantiate()
		add_child(novo_carro)
		var pistas_e_esq = pistas_rapidas_e_esq[randi_range(0, pistas_rapidas_e_esq.size() - 1)]
		novo_carro.position = Vector2(-10, pistas_e_esq)
		novo_carro.set_linear_velocity(Vector2(randf_range(450, 480), 0))  
		novo_carro.set_linear_damp(0)
	if randi() % 2 == 0:
		var novo_carro = CENA_CARROS.instantiate()
		add_child(novo_carro)
		var pistas_e_dir = pistas_rapidas_e_dir[randi_range(0, pistas_rapidas_e_dir.size() - 1)]
		novo_carro.position = Vector2(1290, pistas_e_dir)
		novo_carro.rotation_degrees = 180
		novo_carro.set_linear_velocity(Vector2(randf_range(-450, -480), 0))  
		novo_carro.set_linear_damp(0)
	
func _on_timer_carros_lentos_timeout():
	if randi() % 2 == 0:
		var novo_carro = CENA_CARROS.instantiate()
		add_child(novo_carro)
		var pistas_e_esq = pistas_lentas_e_esq[randi_range(0, pistas_lentas_e_esq.size() - 1)]
		novo_carro.position = Vector2(-10, pistas_e_esq)
		novo_carro.set_linear_velocity(Vector2(randf_range(300, 320), 0))
		novo_carro.set_linear_damp(0)
	if randi() % 3 == 0:
		var novo_carro = CENA_CARROS.instantiate()
		add_child(novo_carro)
		var pistas_e_dir = pistas_lentas_e_dir[randi_range(0, pistas_lentas_e_dir.size() - 1)]
		novo_carro.position = Vector2(1290, pistas_e_dir)
		novo_carro.rotation_degrees = 180
		novo_carro.set_linear_velocity(Vector2(randf_range(-300, -320), 0))
		novo_carro.set_linear_damp(0)

func _on_player_pontua():
	if score1 < 10:
		score1 += 1
		$HUD/placar.text = str(score1)
		$AudioPontoP1.play()
		print("Player pontuou")
	if score1 >= 10:
		$AudioTema.stop()
		$AudioVitoria.play()
		$TimerCarrosRapidos.stop()
		$TimerCarrosLentos.stop()
		$HUD/mensagem.text = "player 1 ganhou!"
		$HUD/botaoreiniciar.show()
		timer.stop()

func _on_hud_reinicia():
	get_tree().reload_current_scene()


func _on_player_2_pontua() -> void:
	if score2 < 10:
		score2 += 1
		$HUD/placar2.text = str(score2)
		$AudioPontoP2.play()
	if score2 >= 10:
		$AudioTema.stop()
		$AudioVitoria.play()
		$TimerCarrosRapidos.stop()
		$TimerCarrosLentos.stop()
		$HUD/mensagem.text = "player 2 ganhou!"
		$HUD/botaoreiniciar.show()
		timer.stop()
