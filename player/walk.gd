extends NodeState

@export var player: Player
@export var speed : float = 70
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

func _on_process(_delta : float) -> void:
	pass

func _on_physics_process(_delta : float) -> void:
	if Input.is_action_pressed("left"):
		animation_player.play("walkL")	
		player.direction = Vector2.LEFT
	elif Input.is_action_pressed("right"):
		animation_player.play("walkR")
		player.direction = Vector2.RIGHT
	else: 
		transition.emit("idle")
	player.velocity = player.direction * speed 
	player.move_and_slide()

func _on_next_transitions() -> void:
	pass


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	animation_player.stop()
