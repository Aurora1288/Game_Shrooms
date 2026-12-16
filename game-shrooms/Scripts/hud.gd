extends CanvasLayer

@onready var label_score: Label = $LabelScore
@onready var label_lives: Label = $LabelLives
@onready var button_start: Button = $Menu/ButtonStart
@onready var button_difficulty: Button = $Menu/ButtonDifficulty

signal start_game()

var total_lives = 2
var total_points = 0

func _on_button_start_pressed() -> void:
	button_start.hide ()
	button_difficulty.hide ()
	start_game.emit()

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
		
