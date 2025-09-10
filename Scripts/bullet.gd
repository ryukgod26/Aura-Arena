extends Area2D

@export var speed:float = 400.0
var target = null
@export var damage = 3
@onready var bullet_timer:Timer = $"../game_manager/Bullet_Timer"
var has_hit:bool = false

func _process(delta: float) -> void:
	if has_hit:
		return
	if target and is_instance_valid(target):
		look_at(target.global_position)
		position += transform.x * speed * delta
	
	#print(target)
func _ready() -> void:
	target = get_nearest_enemy()

func get_nearest_enemy():
	var nearest = null
	var shortest_distance = INF
	for enemy in get_tree().get_nodes_in_group("enemy"):
		if not is_instance_valid(enemy):
			continue
		var dist = global_position.distance_to(enemy.global_position)
		if dist < shortest_distance:
			shortest_distance = dist
			nearest = enemy
	return nearest

	
func _on_body_entered(body):
	print('Body Entered Called')
	if body.is_in_group("enemy"):
		body.take_damage(damage)
		has_hit = true
		queue_free()
