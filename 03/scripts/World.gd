extends Node2D
class_name World

@export var angleInput: SpinBox
@export var forceInput: SpinBox
var cannon_ball = preload("res://scenes/CannonBall.tscn")
signal angleCannonSignal (value: float)
signal forceCannonSignal (value: float)

func emitter_cannon_angle() -> void:
	angleCannonSignal.emit(_get_angle_value())
	
func emitter_cannon_force() -> void:
	forceCannonSignal.emit(_get_force_value())

func _on_fire_button_pressed() -> void:
	var projectile: CannonBall = cannon_ball.instantiate()
	var cannon = get_tree().get_first_node_in_group("PlayerCannon")
	var angle = _get_angle_value()
	var force = _get_force_value()
	var direction = Vector2.RIGHT.rotated(deg_to_rad(-angle))
	#var direction = Vector2(32, 0).rotated(deg_to_rad(-angle))
	var spawn_offset = 32
	var spawn_position = cannon.global_position + direction * spawn_offset
	#var spawn_position = cannon.global_position + direction
	add_child(projectile)
	projectile.launch(spawn_position, direction, force)
	prints(
		"cannon.global_position", cannon.global_position, 
		"direction", direction, 
		"spawn_offset", spawn_offset
	)
	prints(
		"cannon.global_position", cannon.global_position, 
		"direction * spawn_offset", direction * spawn_offset
	)
	prints(
		"cannon.global_position + direction * spawn_offset ",
		cannon.global_position + direction * spawn_offset, 
	)

func _on_angle_input_value_changed(value: float) -> void:
	emitter_cannon_angle()

func _on_force_input_value_changed(value: float) -> void:
	emitter_cannon_force()
	
func _get_angle_value() -> float:
	return angleInput.get_line_edit().text.to_float()

func _get_force_value() -> float:
	return forceInput.get_line_edit().text.to_float()
