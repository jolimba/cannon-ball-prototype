extends RigidBody2D
class_name CannonBall
var dock_position: Marker2D

func _ready() -> void:
	#dock_position = get_tree().get_first_node_in_group("PlayerCannon").dock_position
	#global_position = dock_position.global_position
	#await get_tree().create_timer(10.0).timeout
	#queue_free()
	pass

func launch(start_position: Vector2, direction: Vector2, force: float) -> void:
	global_position = start_position
	#var spawn_offset = 32
	#global_position = dock_position.global_position + direction * spawn_offset
	var impulse = direction * force
	apply_impulse(impulse)
	await get_tree().create_timer(10.0).timeout
	queue_free()

#func launch(angle: float, force: float) -> void:
	#var direction = Vector2(1, -1).normalized()
	#linear_velocity = direction * force
