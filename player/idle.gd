extends NodeState
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var player: Player = $"../.."

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	pass
	
	
	
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		transition.emit("walk")


func _on_next_transitions() -> void:
	pass


func _on_enter() -> void:
	animation_player.play("idleF")


func _on_exit() -> void:
	animation_player.stop()
