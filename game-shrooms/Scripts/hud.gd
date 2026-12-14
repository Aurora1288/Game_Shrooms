extends CanvasLayer

@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var button_start: Button = $VBoxContainer/ButtonStart

func _on_button_start_pressed() -> void:
	button_start.hide ()
