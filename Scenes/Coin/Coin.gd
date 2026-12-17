class_name Coin
extends Area2D


const GROUP_NAME: String = "coin"

@onready var sound: AudioStreamPlayer = $Sound

func _enter_tree() -> void:
	add_to_group(GROUP_NAME)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		hide()
		sound.play()

func _on_sound_finished() -> void:
	queue_free()
