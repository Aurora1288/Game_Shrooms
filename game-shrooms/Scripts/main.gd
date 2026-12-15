extends Node2D

var object_scene: PackedScene = preload("res://Scenes/shrooms.tscn")
@onready var timer: Timer = $Timer

var timer_down: float = 0.02
var remove_rectangle : Array[Rect2] = [
	Rect2(0,0,75,220),
	Rect2(0,950,75,1150)]
	
func _on_timer_timeout() -> void:
	spawn()
	timer.start(timer.wait_time - timer_down)
	
func spawn() -> Node2D:
	var size_screen = get_viewport_rect().size
	var random_x = randf_range(0.0, size_screen.x)
	var random_y = randf_range(0.0, size_screen.y)
	print ("toto")
	var instance = object_scene.instantiate()
	instance.position = Vector2(random_x, random_y)
	add_child(instance)
	instance.add_points.connect($HUD.new_points)

	return(instance)
	
