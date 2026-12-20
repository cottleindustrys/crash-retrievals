extends CanvasLayer
## Minimal HUD: interaction prompt and mission clock.

@onready var prompt_label: Label = $Prompt
@onready var clock_label: Label = $Clock


func _ready() -> void:
	GameState.prompt_changed.connect(func(t: String) -> void: prompt_label.text = t)


func _process(_delta: float) -> void:
	var t := int(GameState.mission_time_left)
	clock_label.text = "%02d:%02d" % [t / 60, t % 60]
