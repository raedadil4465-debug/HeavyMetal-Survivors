extends CanvasLayer

@onready var knob : TextureRect= $Knob
@onready var levelLabel : Label= $LevelLabel


func _ready() -> void:
	knob.pivot_offset = knob.size /2.0
	
	Amp.level_changed.connect(_on_levelChanged)
	
	_on_levelChanged(Amp.level)
func _on_levelChanged(new_level: int) -> void:
	knob.rotation_degrees = lerpf(-135.0, 135.0, Amp.Ratio())
	levelLabel.text = str(new_level)
	
	if new_level == 11:
		levelLabel.modulate = Color.RED
		knob.modulate = Color.RED
	else:
		levelLabel.modulate = Color.WHITE
		knob.modulate = Color.WHITE
