extends Area2D

@export var character: CharacterBody2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		visible = false
		audio_stream_player_2d.play()
		await audio_stream_player_2d.finished
		queue_free()
		
