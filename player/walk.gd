extends NodeState

@export var player: Player

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
var current_acceleration:float
var current_direction: float = 0
@export var acceleration: float = 50
func _on_process(_delta : float) -> void:
	#print(direction)
	pass

func _on_physics_process(_delta : float) -> void:
	if direction.x == 0:
		transition.emit("idle")
	if player.is_on_floor() and Input.is_action_pressed("up"):
		transition.emit("jump")
	
func _on_next_transitions() -> void:
	pass

	player.update_velocity(direction.x * player.speed, acceleration)
func _on_enter() -> void:
	if direction.x == -1:
		animation_player.play("walkL")
	else: animation_player.play("walkR")

func _on_exit() -> void:
	animation_player.stop()
