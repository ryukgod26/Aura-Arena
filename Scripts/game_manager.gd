extends Node

@onready var progress_bar: ProgressBar = $"../Player/Control/ProgressBar"
@onready var player: CharacterBody2D = $"../Player"
@onready var bullet_timer: Timer = $Bullet_Timer

@export var enemy_scene: PackedScene
@export var spawn_radius: float = 800.0 
@export var spawn_interval: float = 2.0
@onready var panel: Panel = $"../Player/Camera2D/Panel"

@onready var you_died: Label = $"../Player/Camera2D/Panel/You Died"


@onready var spawn_timer: Timer = $Timer

@export var bullet_scene:PackedScene

@onready var stop_watch_label: Label = $"../Player/StopWatchLabel"

var time_elapsed := 0.0
var is_running = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_timer.wait_time = spawn_interval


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
