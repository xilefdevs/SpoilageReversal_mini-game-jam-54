extends NodeState
@onready var player: Player = $"../.."
@onready var monkey_walk: Sprite2D = $"../../monkeyWalk"
@onready var victoryanim: AnimatedSprite2D = $"../../victoryanim"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	pass


func _on_next_transitions() -> void:
	pass


func _on_enter() -> void:
	player.set_physics_process(false)
	animation_player.stop()
	monkey_walk.hide()
	victoryanim.show()
	victoryanim.play("default")
	player.update_velocity(0.0, 0.0)
	


func _on_exit() -> void:
	pass


func _on_victoryanim_animation_finished() -> void:
	player.set_physics_process(true)
	victoryanim.stop()
	monkey_walk.show()
	victoryanim.hide()
	transition.emit("idle")
