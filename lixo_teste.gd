
extends RigidBody3D

const ALTURA_AGUA: float = 0.0
const RIGIDEZ_EMPUXO: float = 8.0
const AMORTECIMENTO_AGUA: float = 1.5

@onready var ponto_flutuacao: Node3D = $Ponto_Flutuacao

func _physics_process(_delta):
	aplicar_empuxo()

func aplicar_empuxo():
	var profundidade = ALTURA_AGUA - ponto_flutuacao.global_position.y

	if profundidade > 0.0:
		var forca = (
			mass * 9.8
			+ 30.0 * profundidade
			- 8.0 * linear_velocity.y
		)

		forca = maxf(forca, 0.0)

		apply_central_force(Vector3.UP * forca)
