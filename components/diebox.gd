extends Area2D
@onready var player: Player = $"../Player"
@onready var respawnpoint: Vector2 = Vector2(31, 82)
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _on_body_entered(body: Node2D) -> void:
	if body is Player: 
		audio_stream_player.play()
		print("died")
		player.global_position = respawnpoint
		
