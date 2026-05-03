extends Area2D
@onready var player: Player = $"../Player"
@onready var respawnpoint: Vector2 = Vector2(31, 82)

func _on_body_entered(body: Node2D) -> void:
	if body is Player: 
		print("died")
		player.global_position = respawnpoint
		
