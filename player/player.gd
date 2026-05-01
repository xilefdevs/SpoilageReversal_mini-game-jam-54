class_name Player
extends CharacterBody2D

var direction: Vector2 = Vector2.ZERO
@export var speed: float = 10.5
@export var gravity: float = 200


func _ready() -> void:
	pass


func _physics_process(_delta: float) -> void:
	velocity.y += gravity * _delta
	move_and_slide()
	pass

func update_velocity(_velocity:float, _acceleration:float)-> void:
	velocity.x = move_toward(velocity.x, _velocity, _acceleration)
	pass
