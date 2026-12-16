extends Node3D

@export var sensibilidade: float = 0.005
@export var velocidade_zoom: float = 0.5
@export var zoom_minimo: float = 2.0
@export var zoom_maximo: float = 15.0

var rotacao_vertical: float = -0.3
var rotacao_horizontal: float = 0.0

@onready var spring_arm: SpringArm3D = $SpringArm3D

func _ready():
	rotation = Vector3(rotacao_vertical, rotacao_horizontal, 0)

func _input(event):

	# Girar com botão direito
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			if event.pressed:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			else:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

		# Zoom com rodinha
		if event.pressed:
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				spring_arm.spring_length -= velocidade_zoom

			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				spring_arm.spring_length += velocidade_zoom

			spring_arm.spring_length = clamp(
				spring_arm.spring_length,
				zoom_minimo,
				zoom_maximo
			)

	# Movimento do mouse
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotacao_horizontal -= event.relative.x * sensibilidade
			rotacao_vertical -= event.relative.y * sensibilidade

			rotacao_vertical = clamp(
				rotacao_vertical,
				-1.3,
				1.3
			)

			rotation = Vector3(
				rotacao_vertical,
				rotacao_horizontal,
				0
			)
