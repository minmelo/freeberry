extends Control

func _on_jogador_1_pressed():
	Global.modo_jogo = 1
	get_tree().change_scene_to_file("res://main.tscn")

func _on_jogador_2_pressed():
	Global.modo_jogo = 2
	get_tree().change_scene_to_file("res://main.tscn")
