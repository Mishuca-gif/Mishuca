extends Node
@onready var pause_panel: Panel = %PausePanel
@onready var restart_settings: Node = %restart_settings


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var esc_pressed = Input.is_action_just_pressed("pause")
	if (esc_pressed == true):
		get_tree().paused = true
		pause_panel.show()


func _on_button_pressed() -> void:
	pause_panel.hide()
	get_tree().paused = false


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scene/main_menu/main_menu.tscn")


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()
	



func _on_settings_pressed() -> void:
		get_tree().paused = true
		pause_panel.show()
