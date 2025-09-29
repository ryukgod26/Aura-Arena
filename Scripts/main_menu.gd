extends Control

var button_type = null
@onready var fade_transition: ColorRect = $fade_transition
@onready var fade_timer: Timer = $fade_transition/fade_timer
@onready var animation_player: AnimationPlayer = $fade_transition/AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	button_type = 'start'
	fade_transition.show()
	fade_timer.start()
	animation_player.play('fade_in')



func _on_options_pressed() -> void:
	button_type = 'options'
	fade_transition.show()
	fade_timer.start()
	animation_player.play('fade_in')


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_fade_timer_timeout() -> void:
	if button_type == 'start':
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
	elif button_type == 'options':
		get_tree().change_scene_to_file("res://Scenes/options.tscn")
