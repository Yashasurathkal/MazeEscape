extends Area2D


@export_enum("red","blue","yellow","green","main")
var key_color: String = "blue"

@onready var sound: AudioStreamPlayer2D = $Sound
@onready var sprite_2d: Sprite2D = $Sprite2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameManager.collect_key(key_color)
		sprite_2d.hide()
		sound.play()


func _on_sound_finished() -> void:
	queue_free()
