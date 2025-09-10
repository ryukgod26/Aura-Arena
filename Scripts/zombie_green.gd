extends Area2D

@export var health = 3
@onready var player: CharacterBody2D = $"../Player"
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var attacking:bool = false
const DAMAGE:int = 5
@export var speed:float = 150.0
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var damage_timer: Timer = $Timer
@export var damage_interval: float = 1.0 
var player_inside := false


signal player_damaged(amount:int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		var direction = (player.global_position - global_position).normalized()
		
		position += direction * speed * delta
		if not attacking:
			if player.global_position.x < global_position.x:			
				animated_sprite.flip_h = true
			else:
				animated_sprite.flip_h = false
			animated_sprite.play("Run")




func take_damage(amount:int):
	health -= amount
	if health <= 0:
		animation_player.play("death")


	


func _on_timer_timeout() -> void:
	if player_inside:
		print("Player takes damage")
		emit_signal("player_entered")


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		print('Player has collideed with enemy')
		player_inside=true
		damage_timer.start()
		animated_sprite.play("Attack")
		attacking = true
		emit_signal('player_damaged',DAMAGE)
	


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group('player'):
		player_inside = false
		attacking = false
		damage_timer.stop()


func _on_area_entered(area: Area2D) -> void:
	
	if area.is_in_group('weapon'):
		print('Weapon')
		print('test')
		area.queue_free()
		take_damage(3)
	print(area)
