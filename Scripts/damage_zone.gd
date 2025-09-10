extends Area2D



@onready var damage_timer: Timer = $Timer
@export var damage_interval: float = 1.0 

var player_inside := false

func _ready() -> void:
	damage_timer.one_shot = false
	damage_timer.autostart = false




	
	
#func _process(delta: float) -> void:
	#for body in get_overlapping_bodies():
		#if body.name == "Player": # Or use group check
			#emit_signal("player_entered")


	
	



func _on_timer_timeout() -> void:
	if player_inside:
		print("Player takes damage")
		emit_signal("player_entered")
