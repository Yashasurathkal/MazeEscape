extends StaticBody2D

@export_enum("red","blue","green","yellow","main")
var door_color: String = "blue"

@onready var sound: AudioStreamPlayer2D = $Sound
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var wall: CollisionShape2D = $Wall
@onready var detection_area: Area2D = $DetectionArea

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body == self:
		return
	if body.is_in_group("player"):
		if GameManager.has_key(door_color):
			open_door()

func open_door():
	wall.set_deferred("disabled",true)
	sprite_2d.hide()
	detection_area.set_deferred("monitoring",false)
	sound.play()


func _on_sound_finished() -> void:
	queue_free()
