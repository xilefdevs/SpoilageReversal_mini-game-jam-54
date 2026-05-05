extends Area2D
@onready var timefragment: Area2D = $"."
signal collected
@onready var game: Node2D = $"../.."


func _ready() -> void:
	timefragment.connect("collected", game.tfcollected)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		emit_signal("collected")
		queue_free()
