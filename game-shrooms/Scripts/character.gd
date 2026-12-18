extends CharacterBody2D

@onready var girl_sprite: Sprite2D = $GirlSprite
@onready var menu: VBoxContainer = $"../HUD/Menu"
@onready var menu_game_over: VBoxContainer = $"../HUD/MenuGameOver"

func _physics_process(delta: float) -> void:
	var speed = 200
	var direction: float = 0.0
	if not menu.visible and not menu_game_over.visible:
		if (Input.is_action_pressed("ui_left")):
			direction -= 1.0
			position.x += delta * speed * direction
			$GirlSprite.flip_h = true
		elif (Input.is_action_pressed("ui_right")):
			direction += 1.0
			position.x += delta * speed * direction
			$GirlSprite.flip_h = false
		elif (Input.is_action_pressed("ui_up")):
			direction -= 1.0
			position.y += delta * speed * direction
		elif (Input.is_action_pressed("ui_down")):
			direction += 1.0
			position.y += delta * speed * direction
	
