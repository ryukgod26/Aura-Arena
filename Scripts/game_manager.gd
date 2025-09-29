extends Node

@onready var progress_bar: ProgressBar = $"../Player/Control/ProgressBar"
@onready var player: CharacterBody2D = $"../Player"
@onready var bullet_timer: Timer = $Bullet_Timer

@export var zombie_queen_scene:PackedScene
@export var enemy_scene: PackedScene
@export var spawn_radius: float = 400.0 
@export var spawn_interval: float = 2.0
@onready var panel: Panel = $"../Player/Camera2D/Panel"

@onready var you_died: Label = $"../Player/Camera2D/Panel/You Died"


@onready var spawn_timer: Timer = $Timer

@export var bullet_scene:PackedScene
@export var health_pickup_Scene:PackedScene

@onready var stop_watch_label: Label = $"../Player/StopWatchLabel"

@onready var fade_transition = $fade_transition/AnimationPlayer


var time_elapsed := 0.0
var is_running = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.wait_time = spawn_interval
	fade_transition.play('fade_out')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_running:
		time_elapsed += delta
		stop_watch_label.text = str(time_elapsed).pad_decimals(2)

func _on_player_update_health(HEALTH: int) -> void:
	progress_bar.value = HEALTH


func _on_timer_timeout() -> void:
	if not enemy_scene or not player:
		print('Enemy not Spawned')
		return
	var angle = randf_range(0, TAU) # TAU = 2π
	var spawn_offset = Vector2(cos(angle), sin(angle)) * spawn_radius
	var spawn_position = player.global_position + spawn_offset

	var enemy = enemy_scene.instantiate()
	enemy.connect("player_damaged", Callable(player, "_on_zombie_green_player_damaged"))
	enemy.add_to_group('enemy')
	enemy.global_position = spawn_position
	
	get_tree().current_scene.add_child(enemy)
	


func _on_bullet_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = player.global_position
	bullet.add_to_group('weapon')
	get_tree().current_scene.add_child(bullet)


func _on_player_player_died() -> void:
	is_running = false
	you_died.text =  "You Died. You Survived %.2f Seconds." % time_elapsed
	panel.visible = true
	bullet_timer.stop()
	


func _on_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_queen_zombie_timer_timeout() -> void:
	if not zombie_queen_scene or not player:
		print('Queen not Spawned')
		return
	var angle = randf_range(0, TAU) # TAU = 2π
	var spawn_offset = Vector2(cos(angle), sin(angle)) * spawn_radius
	var spawn_position = player.global_position + spawn_offset
	
	var quene_enemy = zombie_queen_scene.instantiate()
	quene_enemy.connect("player_damaged", Callable(player, "_on_zombie_green_player_damaged"))
	quene_enemy.add_to_group('enemy')
	quene_enemy.global_position = spawn_position
	
	get_tree().current_scene.add_child(quene_enemy)


func _on_health_timer_timeout() -> void:
	if not health_pickup_Scene or not player:
		print('Health Pickup not Spawned')
		return
	var spawn_offset = Vector2(spawn_radius,spawn_radius)
	var spawn_position =  spawn_offset
	
	var health_pickup = health_pickup_Scene.instantiate()
	health_pickup.connect("health_box_picked", Callable(player, "_on_zombie_green_player_damaged"))
	health_pickup.add_to_group('pickups')
	health_pickup.global_position = spawn_position
	
	get_tree().current_scene.add_child(health_pickup)
