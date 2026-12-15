extends CanvasLayer

@onready var label_score: Label = $LabelScore
@onready var button_start: Button = $Menu/ButtonStart
@onready var label_lives: Label = $LabelLives
var total_lives = 2
var total_points = 0

func _on_button_start_pressed() -> void:
	button_start.hide ()

func new_points(points = 0):
	total_points += points
	label_score.text = "Score: " + str(total_points)
	print("tata")

func new_lives(points = 1):
	total_lives += points
	label_lives.text = "Lives: " + str(total_lives)
	print("tata")

func _ready() -> void:
	new_points()
	new_lives()
