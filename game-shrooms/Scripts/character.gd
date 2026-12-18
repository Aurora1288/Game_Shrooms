extends CharacterBody2D

@onready var girl_sprite: Sprite2D = $GirlSprite
@onready var menu: VBoxContainer = $"../HUD/Menu"
@onready var menu_game_over: VBoxContainer = $"../HUD/MenuGameOver"
@export var speed = 0

func _physics_process(delta: float) -> void:
	speed = 225
	if not menu.visible and not menu_game_over.visible:
		var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		position += delta * speed * direction
		if direction.x < 0 or direction.x > 0:
			girl_sprite.flip_h = direction.x < 0
