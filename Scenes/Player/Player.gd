class_name Player
extends CharacterBody2D


@export var speed: float = 120.0
@onready var player: AnimatedSprite2D = $Player


func _physics_process(delta: float) -> void:
	handle_movement()
	update_animation()

func handle_movement() -> void:
	var direction = Input.get_vector(
		"left",
		"right",
		"up",
		"down"
	)
	velocity = direction * speed
	move_and_slide()

func update_animation() -> void:
	var direction = Input.get_vector(
		"left",
		"right",
		"up",
		"down"
	)
	if direction == Vector2.ZERO:
		player.play("idle")
	elif direction.x < 0:
		player.play("left")
	elif  direction.x > 0:
		player.play("right")
	elif  direction.y < 0:
		player.play("up")
	elif  direction.y > 0:
		player.play("down")
