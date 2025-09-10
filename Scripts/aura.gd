extends Area2D

const DAMAGE = 1


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('enemy'):
		if body.has_method('take_damage'):
			body.take_damage(DAMAGE)
