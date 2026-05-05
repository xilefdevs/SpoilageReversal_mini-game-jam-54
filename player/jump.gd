extends NodeState
@onready var player: Player = $"../.."
@export var jump_velocity: float = 300
@export var acceleration: float = 2
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var jumpsfx: AudioStreamPlayer2D = $jumpsfx




func _on_process(_delta : float) -> void:
	pass
	
	
		
		
func _on_physics_process(_delta : float) -> void:
	player.update_velocity(direction.x * player.speed, acceleration)
	if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
			transition.emit("walk")
	if player.is_on_floor() and direction.x == 0:
		transition.emit("idle")
	

func _on_next_transitions() -> void:
	pass


func _on_enter() -> void:
	jumpsfx.play()
	player.global_position.y -= 1
	player.velocity.y = -jump_velocity
	
	pass

func _on_exit() -> void:
	pass
