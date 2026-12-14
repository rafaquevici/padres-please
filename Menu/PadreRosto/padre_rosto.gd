extends Node2D


@export var iris_max_distance: float = 6.0
@export var pupil_max_distance: float = 7.0
@export var full_look_distance: float = 300.0
@export var follow_speed: float = 10.0

const LEFT_EYE_CENTER := Vector2(270, 466)
const RIGHT_EYE_CENTER := Vector2(467, 458)

@onready var olho_esquerdo: Sprite2D = $OlhoEsquerdo
@onready var olho_direito: Sprite2D = $OlhoDireito
@onready var pupila_esquerda: Sprite2D = $PupilaEsquerda
@onready var pupila_direita: Sprite2D = $PupilaDireita


func _process(delta: float) -> void:

	var mouse := get_local_mouse_position()

	_look_at_mouse(olho_esquerdo, pupila_esquerda, LEFT_EYE_CENTER, mouse, delta)
	_look_at_mouse(olho_direito, pupila_direita, RIGHT_EYE_CENTER, mouse, delta)


func _look_at_mouse(eye: Sprite2D, pupil: Sprite2D, center: Vector2, mouse: Vector2, delta: float) -> void:
	var to_mouse := mouse - center
	var direction := to_mouse.normalized()
	var strength := clampf(to_mouse.length() / full_look_distance, 0.0, 1.0)

	var eye_target := direction * iris_max_distance * strength
	var pupil_target := eye_target + direction * pupil_max_distance * strength

	var t := 1.0 - exp(-follow_speed * delta)
	eye.position = eye.position.lerp(eye_target, t)
	pupil.position = pupil.position.lerp(pupil_target, t)
