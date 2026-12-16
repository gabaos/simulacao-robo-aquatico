
extends Node

# =========================
# CONFIGURAÇÃO DO SISTEMA
# =========================

@export var potencia_nominal_painel: float = 100.0
@export var capacidade_bateria: float = 500.0
@export var carga_inicial_percentual: float = 80.0
@export var consumo_eletronicos: float = 15.0

# Um dia simulado dura 120 segundos
@export var duracao_dia: float = 120.0

# =========================
# VARIÁVEIS DO SISTEMA
# =========================

var energia_bateria: float
var porcentagem_bateria: float

var irradiancia: float = 0.0
var potencia_solar: float = 0.0
var potencia_consumida: float = 0.0

var horario_simulado: float = 12.0
var tempo_simulacao: float = 60.0

func _ready():
	energia_bateria = capacidade_bateria * carga_inicial_percentual / 100.0
	atualizar_bateria()

func _process(delta):
	tempo_simulacao += delta

	calcular_irradiancia()
	calcular_potencia_solar()
	calcular_consumo()
	atualizar_bateria(delta)
	
	print(
	"Hora: ", "%.1f" % horario_simulado,
	" | Irradiância: ", "%.2f" % irradiancia,
	" | Solar: ", "%.1f W" % potencia_solar,
	" | Bateria: ", "%.2f%%" % porcentagem_bateria
)

	print("Tempo: ", tempo_simulacao, " | Hora: ", horario_simulado)

# =========================
# CICLO SOLAR
# =========================

func calcular_irradiancia():
	var fase = fposmod(tempo_simulacao, duracao_dia)
	horario_simulado = fase / duracao_dia * 24.0

	if horario_simulado >= 6.0 and horario_simulado <= 18.0:
		var progresso = (horario_simulado - 6.0) / 12.0
		irradiancia = sin(progresso * PI)
	else:
		irradiancia = 0.0

# =========================
# GERAÇÃO SOLAR
# =========================

func calcular_potencia_solar():
	potencia_solar = potencia_nominal_painel * irradiancia

# =========================
# CONSUMO
# =========================

func calcular_consumo():
	potencia_consumida = consumo_eletronicos

# =========================
# BATERIA
# =========================

func atualizar_bateria(delta = 0.0):
	var saldo = potencia_solar - potencia_consumida

	energia_bateria += saldo * delta / 3600.0

	energia_bateria = clampf(
		energia_bateria,
		0.0,
		capacidade_bateria
	)

	porcentagem_bateria = (
		energia_bateria / capacidade_bateria
	) * 100.0
