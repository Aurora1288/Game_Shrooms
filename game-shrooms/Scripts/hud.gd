extends CanvasLayer

@onready var label_score: Label = $LabelScore
@onready var button_start: Button = $Menu/ButtonStart
var total_points = 0

func _on_button_start_pressed() -> void:
	button_start.hide ()

func new_points(points = 0):
	total_points += points
	label_score.text = "Score: " + str(total_points)
	print("tata")

func _ready() -> void:
	new_points()
