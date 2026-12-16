
extends RigidBody3D

const ALTURA_AGUA: float = 0.0
const RIGIDEZ_EMPUXO: float = 500.0
const AMORTECIMENTO_AGUA: float = 20.0
var cesta_removida: bool = false
var transform_cesta_original: Transform3D
var cesta: Node3D

@onready var ponto_esquerdo: Node3D = $Ponto_Flutuacao_Esquerdo
@onready var ponto_direito: Node3D = $Ponto_Flutuacao_Direito

func _ready():
	axis_lock_angular_x = true
	axis_lock_angular_z = true
	axis_lock_angular_y = false
	print("Sistema de flutuacao iniciado")
	print("Ponto esquerdo: ", ponto_esquerdo.global_position)
	print("Ponto direito: ", ponto_direito.global_position)
	cesta = $Encaixe_Cesta/Cesta_Coletora
	transform_cesta_original = cesta.transform

func _physics_process(_delta):
	aplicar_empuxo(ponto_esquerdo)
	aplicar_empuxo(ponto_direito)
	var aceleracao = Input.get_axis("ui_down", "ui_up") + Input.get_axis("baixo", "cima")
	var direcao = Input.get_axis("ui_right", "ui_left") + Input.get_axis("direita", "esquerda")

	aceleracao = clamp(aceleracao, -1.0, 1.0)
	direcao = clamp(direcao, -1.0, 1.0)
	apply_torque(Vector3.UP * direcao * 1.5)

	var frente = -global_transform.basis.z

	apply_central_force(frente * aceleracao * 10.0)
	girar_helices(_delta)

func aplicar_empuxo(ponto: Node3D):
	var profundidade: float = ALTURA_AGUA - ponto.global_position.y

	if profundidade > 0.0:
		var velocidade: float = linear_velocity.y

		var forca: float = (
			RIGIDEZ_EMPUXO * profundidade
			- AMORTECIMENTO_AGUA * velocidade
		)

		forca = maxf(forca, 0.0)

		var posicao_relativa = ponto.global_position - global_position

		apply_force(
			Vector3.UP * forca,
			posicao_relativa
		)
@onready var helice_esquerda = $Propulsor_Esquerdo/Helice
@onready var helice_direita = $Propulsor_Direito/Helice

func girar_helices(delta):
	var velocidade = linear_velocity.length()

	if velocidade > 0.1:
		helice_esquerda.rotate_z(15.0 * delta * velocidade)
		helice_direita.rotate_z(15.0 * delta * velocidade)

func _input(event):
	if event.is_action_pressed("Retirar_Cesto"):
		retirar_ou_colocar_cesta()

func retirar_ou_colocar_cesta():
	if not cesta_removida:
		var posicao_cesta = global_position + global_transform.basis.x * 1.0

		cesta.reparent(get_tree().current_scene, true)
		cesta.global_position = posicao_cesta

		cesta_removida = true
		print("Cesta removida!")

	else:
		cesta.reparent($Encaixe_Cesta, false)
		cesta.transform = transform_cesta_original

		cesta_removida = false
		print("Cesta encaixada!")
