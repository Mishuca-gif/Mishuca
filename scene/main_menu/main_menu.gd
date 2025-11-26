extends Node

@onready var button: AudioStreamPlayer = $button


  # Player-ul de sunet

func _ready():
	pass


func _on_quit_pressed() -> void:
	button.play() 
	await get_tree().create_timer(0.2) # Redă sunetul
	print("Iesire din joc...")
	get_tree().quit()

func _on_play_pressed() -> void:
	button.play()  # Redă sunetul
	await button.finished  # Așteaptă să se termine sunetul (opțional)
	get_tree().change_scene_to_file("res://scene/levels/level1.tscn")
