extends AnimatedSprite2D
@onready var banana_sprite: AnimatedSprite2D = $"."

func _on_game_update_banana():
	print("caught")
	banana_sprite.frame += 1
