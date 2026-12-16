
extends Node3D

const CENA_LIXO = preload("res://Lixo_Teste.tscn")

const QUANTIDADE_LIXO = 10
const AREA_GERACAO = 3.0
const ALTURA_LIXO = 0.15

func _ready():
	randomize()
	gerar_lixos()

func gerar_lixos():
	for i in range(QUANTIDADE_LIXO):
		var lixo = CENA_LIXO.instantiate()

		add_child(lixo)

		lixo.global_position = Vector3(
			randf_range(-AREA_GERACAO, AREA_GERACAO),
			ALTURA_LIXO,
			randf_range(-AREA_GERACAO, AREA_GERACAO)
		)

		lixo.name = "Lixo_Teste_" + str(i + 1)

	print("10 lixos gerados!")
