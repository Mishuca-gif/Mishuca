extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer = $"../AudioStreamPlayer2D"






func _on_body_entered(body: Node2D) -> void:
	if(body.name == "CharacterBody2D"):
		
		
		game_manager.add_point()
		audio_stream_player_2d.play()
		animated_sprite_2d.animation = "dissapearing"
		await get_tree().create_timer(0.5).timeout  
		queue_free()
