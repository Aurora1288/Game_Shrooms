extends Area2D

@onready var timer: Timer = $Timer
var timer_down: float = 0.05
var size_screen = get_viewport_rect().size
var random_x = randf_range(0.0, size_screen.x)
var random_y = randf_range(0.0, size_screen.y)
var remove_rectangle : Array[Rect2] = [
	Rect2(0,0,75,220),
	Rect2 (0,950,75,1150)]
