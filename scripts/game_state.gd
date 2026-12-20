extends Node
## Global mission state: input actions, mission clock and the four Exposure meters.

signal exposure_changed(meter: StringName, value: float)
signal prompt_changed(text: String)

const METERS: Array[StringName] = [&"public", &"press", &"agencies", &"foreign"]

## Seconds until crowds, press and rival teams arrive in force.
var mission_time_left: float = 15.0 * 60.0
var exposure: Dictionary = {}
var clock_running := true


func _ready() -> void:
	_register_inputs()
	for m in METERS:
		exposure[m] = 0.0


func _process(delta: float) -> void:
	if clock_running:
		mission_time_left = max(0.0, mission_time_left - delta)


func add_exposure(meter: StringName, amount: float) -> void:
	exposure[meter] = clampf(exposure.get(meter, 0.0) + amount, 0.0, 100.0)
	exposure_changed.emit(meter, exposure[meter])


func set_prompt(text: String) -> void:
	prompt_changed.emit(text)


func _register_inputs() -> void:
	var keys := {
		&"move_forward": [KEY_W, KEY_UP],
		&"move_back": [KEY_S, KEY_DOWN],
		&"move_left": [KEY_A, KEY_LEFT],
		&"move_right": [KEY_D, KEY_RIGHT],
		&"sprint": [KEY_SHIFT],
		&"interact": [KEY_E],
		&"flashlight": [KEY_F],
		&"pause": [KEY_ESCAPE],
	}
	for action in keys:
		if InputMap.has_action(action):
			continue
		InputMap.add_action(action)
		for code in keys[action]:
			var ev := InputEventKey.new()
			ev.physical_keycode = code
			InputMap.action_add_event(action, ev)
