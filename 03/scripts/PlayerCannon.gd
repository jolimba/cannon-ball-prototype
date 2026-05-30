extends CharacterBody2D
class_name PlayerCannon

@export var dock_position: Marker2D
@export var sprite_cannon: Sprite2D
@export var sprite_wheel: Sprite2D
var cannon_fire_force: float = 0.0
var cannon_fire_angle: float = 0.0

func _ready() -> void:
	sprite_cannon.rotation_degrees -= 45
	var world = get_parent()
	world.angleCannonSignal.connect(_set_angle)
	world.forceCannonSignal.connect(_set_force)

func _set_angle(angle: float) -> void:
	cannon_fire_angle = angle
	sprite_cannon.rotation_degrees = angle * -1

func _set_force(force: float) -> void:
	cannon_fire_force = force
