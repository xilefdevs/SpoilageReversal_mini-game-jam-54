extends Area2D
@onready var timefragment: Area2D = $"."
signal collected
@onready var game: Node2D = $"../.."
@onready var collected_sfx: AudioStreamPlayer2D = $collectedSFX
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	timefragment.connect("collected", game.tfcollected)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		collected_sfx.play()
		emit_signal("collected")
		animated_sprite_2d.hide()
		collision_shape_2d.queue_free()
