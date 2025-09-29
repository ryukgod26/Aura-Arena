extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
@onready var damage_cooldown: Timer = $InvincibleTimer
var can_take_damage: bool = true
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var last_direction = Vector2.RIGHT
var health = 100
var died:bool = false
signal player_died()
signal update_health(HEALTH:int)

func _physics_process(delta: float) -> void:
	if died:
		return
	# Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	var direction := Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	).normalized()
	velocity = direction * SPEED

	# Update animation based on movement
	if direction != Vector2.ZERO:
		last_direction = direction
		if abs(direction.x) > abs(direction.y):
			animated_sprite.play("Run_right" if direction.x > 0 else "Run_left")
		else:
			animated_sprite.play("Run_down" if direction.y > 0 else "Run_up")
	else:
		# Play idle animation based on last movement direction
		if abs(last_direction.x) > abs(last_direction.y):
			animated_sprite.play("Idle_right" if last_direction.x > 0 else "Idle_left")
		else:
			animated_sprite.play("Idle_down" if last_direction.y > 0 else "Idle_up")

	move_and_slide()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var directionx := Input.get_axis("move_left", "move_right")
	#var directiony := Input.get_axis("move_up","move_down")
		#
		#
		#
		#
	#if directionx or directiony:
		#if directionx && !directiony:
			#velocity.x = directionx * SPEED
			#print(velocity.x)
			#if directionx > 0:
				#animated_sprite.play("Run_right")
			#elif directionx < 0:
				#animated_sprite.play("Run_left")
		#if ! directionx && directiony:
			#velocity.y = directiony * SPEED
			#if directiony < 0:
				#animated_sprite.play("Run_up")
			#elif directiony > 0:
				#animated_sprite.play("Run_down")
		#if ! directiony && ! directionx:
			#velocity.y = move_toward(velocity.y,0,SPEED)
			#velocity.x = move_toward(velocity.x, 0, SPEED)
			#animated_sprite.play("Idle_right")

	
		

	move_and_slide()

func take_damage(damage:int):
	print("damage function called")
	if not can_take_damage:
		return

	health -= damage
	print("Player has " + str(health) + " HP.")
	update_health.emit(health)

	if health <= 0:
		health = 0
		print("Player Died")
		player_died.emit()
		animation_player.play("death")
		died = true
		

	can_take_damage = true
	damage_cooldown.start()


		

func _on_zombie_green_player_damaged(amount: int) -> void:
	take_damage(amount)
	


func _on_invincible_timer_timeout() -> void:
	can_take_damage =  true


func _on_health_box_health_box_picked(amount: int) -> void:
	health += amount
	print(health)
	if(health > 100):
		health = 100
	update_health.emit(health)
