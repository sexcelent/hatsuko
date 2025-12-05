extends CharacterBody2D
class_name Player

## Velocidad de movimiento del jugador
@export var speed: float = 200.0

## Suavizado del movimiento (0 = sin suavizado, 1 = muy suave)
@export var acceleration: float = 0.2

## Sprite del jugador
@onready var sprite: Sprite2D = $Sprite2D

## Dirección actual del movimiento
var direction: Vector2 = Vector2.ZERO


func _physics_process(_delta: float) -> void:
	# Obtener input del jugador
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	# Normalizar dirección para movimiento diagonal consistente
	if direction.length() > 0:
		direction = direction.normalized()

	# Aplicar movimiento con aceleración suave
	velocity = velocity.lerp(direction * speed, acceleration)

	# Mover el personaje
	move_and_slide()

	# Actualizar animación/orientación según la dirección
	_update_facing_direction()


func _update_facing_direction() -> void:
	"""Actualiza la orientación del sprite según la dirección del movimiento"""
	if direction.x != 0:
		sprite.flip_h = direction.x < 0
