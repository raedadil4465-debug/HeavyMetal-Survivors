extends CanvasLayer

@onready var time: Label = $CenterContainer/VBoxContainer/Survived
@onready var restart_button : Button = $CenterContainer/VBoxContainer/Button

func _ready() -> void:
	restart_button.pressed.connect(_on_restart)
	hide()

func _on_restart() -> void:
	get_tree().paused = false
	Amp.level = 1
	get_tree().reload_current_scene()

func _on_player_player_died() -> void:
	show()
