extends Node
@onready var pause_panel: Panel = %PausePanel
@onready var restart_settings: Node = $"../restart_settings"
@onready var button: AudioStreamPlayer = $button
@onready var main_buttons: VBoxContainer = %MainButtons
@onready var options: Panel = $Options


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Add null checks to prevent errors if nodes aren't found
	if main_buttons:
		main_buttons.visible = true
	if options:
		options.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var esc_pressed = Input.is_action_just_pressed("pause")
	if esc_pressed:
		get_tree().paused = true
		pause_panel.show()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scene/main_menu/main_menu.tscn")


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_settings_pressed() -> void:
	get_tree().paused = true
	pause_panel.show()


func _on_resume_pressed() -> void:
	pause_panel.hide()
	get_tree().paused = false


func _on_options_pressed() -> void:
	if main_buttons and options:
		main_buttons.visible = false
		options.visible = true


func _on_back_options_pressed() -> void:
	# Don't call _ready() directly, create a separate method for this functionality
	if main_buttons and options:
		main_buttons.visible = true
		options.visible = false
