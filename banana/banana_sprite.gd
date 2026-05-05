extends AnimatedSprite2D
@onready var banana_sprite: AnimatedSprite2D = $"."
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_game_update_banana():
	print(banana_sprite.frame)
	banana_sprite.frame += 1


func _on_game_player_victory_trigger() -> void:
	sprite_2d.show()
	animation_player.play("effect")
