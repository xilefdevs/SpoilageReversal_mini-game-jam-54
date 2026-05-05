extends NodeState
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var player: Player = $"../.."


func _on_process(_delta : float) -> void:
	if direction.x != 0:
		transition.emit("walk")
	if Input.is_action_just_pressed("up") and player.is_on_floor():
		transition.emit("jump")
func _on_physics_process(_delta : float) -> void:
	player.update_velocity(0, 8)




func _on_next_transitions() -> void:
	pass


func _on_enter() -> void:
	animation_player.play("idleF")


func _on_exit() -> void:
	animation_player.stop()


func _on_game_player_victory_trigger() -> void:
	transition.emit("victory")
