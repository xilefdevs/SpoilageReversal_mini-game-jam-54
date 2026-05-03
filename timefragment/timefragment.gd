extends Area2D
@onready var timefragment: Area2D = $"."
signal collected

func _ready() -> void:
	timefragment.connect("collected", GameGlobal.tfcollected)


func _on_body_entered(body: Node2D) -> void:
	if body is Player: 
		emit_signal("collected")
		queue_free()
