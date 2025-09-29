extends Area2D

signal health_box_picked(amount:int)
const Amount:int = 5
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	health_box_picked.emit(Amount)
	animation_player.play("Picked")
	print('Health Picked')
	
	
