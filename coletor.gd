
extends Area3D

var quantidade_lixos: int = 0
var lixos_coletados: Dictionary = {}

func _ready():
	body_entered.connect(_ao_detectar_lixo)
	print("Detector da cesta iniciado!")

func _ao_detectar_lixo(corpo):
	if not corpo.name.to_lower().begins_with("lixo_teste"):
		return

	if not corpo is RigidBody3D:
		return

	var id_lixo = corpo.get_instance_id()

	# Impedir coleta duplicada
	if lixos_coletados.has(id_lixo):
		return

	lixos_coletados[id_lixo] = true

	var lixo: RigidBody3D = corpo

	lixo.freeze = true
	lixo.linear_velocity = Vector3.ZERO
	lixo.angular_velocity = Vector3.ZERO
	lixo.collision_layer = 0
	lixo.collision_mask = 0

	lixo.reparent($"../Lixos_Armazenados")

	var coluna = quantidade_lixos % 3
	var linha = int(quantidade_lixos / 3)

	lixo.position = Vector3(
		-0.12 + coluna * 0.12,
		0.07,
		-0.05 + linha * 0.10
	)

	quantidade_lixos += 1

	print("LIXO ARMAZENADO! Total: ", quantidade_lixos)
