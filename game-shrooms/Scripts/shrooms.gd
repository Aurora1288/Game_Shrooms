extends Area2D

@export var character: CharacterBody2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
signal add_points(score: int)
var plus_points = 10
var tween: Tween = create_tween()

func changing_color():
	tween.tween_property(self, "modulate", Color.RED, 5)
	
func _ready() -> void:
	changing_color()


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D: 
		add_points.emit(plus_points)
		visible = false
		audio_stream_player_2d.play()
		await audio_stream_player_2d.finished
		queue_free()
		
