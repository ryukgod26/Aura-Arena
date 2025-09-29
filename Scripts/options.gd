extends Control


var volume_val = AudioServer.get_bus_volume_db(0)
@onready var volume_slider: HSlider = $MarginContainer/VBoxContainer/Volume
@onready var window_mode: OptionButton = $MarginContainer/VBoxContainer/WindowMode

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var is_fullscreen = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	if is_fullscreen:
		window_mode.select(1)
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_volume_value_changed(value: float) -> void:
	volume_val = value
	AudioServer.set_bus_volume_db(0,value/5)


func _on_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on:
		AudioServer.set_bus_volume_db(0,-80)
		volume_slider.set_value_no_signal(0)
	else:
		AudioServer.set_bus_volume_db(0,volume_val)
		volume_slider.set_value_no_signal(volume_val)


func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1080,720))
		1:
			DisplayServer.window_set_size(Vector2i(1600,900))
		2:
			DisplayServer.window_set_size(Vector2i(1920,1080))


func _on_window_mode_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
