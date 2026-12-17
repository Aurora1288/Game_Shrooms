extends CanvasLayer

@onready var label_score: Label = $LabelScore
@onready var label_lives: Label = $LabelLives
@onready var button_start: Button = $Menu/ButtonStart
@onready var button_difficulty: Button = $Menu/ButtonDifficulty
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var label_best_score: Label = $LabelBestScore
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $"../AudioStreamPlayer2D2"


signal start_game()

var total_lives = 2
var total_points = 0
var best_score_save: saves = saves.load_or_create()

func _on_button_start_pressed() -> void:
	button_start.hide ()
	button_difficulty.hide ()
	start_game.emit()

func new_points(points = 0):
	total_points += points
	label_score.text = "Score: " + str(total_points)
	print("tata")
	new_best_score()

func new_lives(points = 1):
	if total_lives <= 0:
		total_lives = 1
		return
	total_lives += points
	label_lives.text = "Lives: " + str(total_lives)
	print("tata")
	if total_lives <= 0:
		game_over()
		return

func new_best_score():
	print ("lala")
	if total_points > best_score_save.best_score:
		best_score_save.best_score = total_points
		best_score_save.save()
	label_best_score.text = "Best Score: " + str(best_score_save.best_score)
	
	

func _ready() -> void:
	new_points()
	new_lives()
	
		
func game_over():
	audio_stream_player_2d_2.stop()
	audio_stream_player_2d.play()
	await get_tree().create_timer(2).timeout
	get_tree().reload_current_scene()
	
