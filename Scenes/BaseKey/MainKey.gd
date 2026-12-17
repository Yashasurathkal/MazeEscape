extends "res://Scenes/BaseKey/BaseKey.gd"

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.collect_key(key_color)
		animated_sprite_2d.hide()
		sound.play()
