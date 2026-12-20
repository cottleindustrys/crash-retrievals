extends Node
## Global mission state: input actions, mission clock and the four Exposure meters.

signal exposure_changed(meter: StringName, value: float)
signal prompt_changed(text: String)
signal choice_requested(title: String, body: String, labels: PackedStringArray)
signal choice_closed
signal debrief_requested(report: Dictionary)

const METERS: Array[StringName] = [&"public", &"press", &"agencies", &"foreign"]

## Seconds until crowds, press and rival teams arrive in force.
var mission_time_left: float = 15.0 * 60.0
var exposure: Dictionary = {}
var clock_running := true
## Story facts set during the mission, e.g. &"film_taken".
var flags: Dictionary = {}
var in_dialogue := false
var _choice_options: Array = []
var _choice_callback: Callable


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


## Opens a choice panel. Each option is {"label": String, "effects": {meter: amount}, "flag": StringName (optional)}.
## on_pick(index) is called after the effects are applied.
func request_choice(title: String, body: String, options: Array, on_pick: Callable = Callable()) -> void:
	_choice_options = options
	_choice_callback = on_pick
	in_dialogue = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var labels := PackedStringArray()
	for o in options:
		labels.append(o["label"])
	choice_requested.emit(title, body, labels)


func resolve_choice(index: int) -> void:
	var option: Dictionary = _choice_options[index]
	for meter in option.get("effects", {}):
		add_exposure(meter, option["effects"][meter])
	if option.has("flag"):
		flags[option["flag"]] = true
	in_dialogue = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	choice_closed.emit()
	if _choice_callback.is_valid():
		_choice_callback.call(index)


## Scores the mission and asks the HUD to show the after-action file.
func finish_mission(cover_story: String) -> void:
	clock_running = false
	var total := 0.0
	for m in METERS:
		total += exposure[m]
	var worst := 0.0
	for m in METERS:
		worst = maxf(worst, exposure[m])
	var result := "CLEAN"
	if flags.get(&"lethal", false) or worst >= 70.0:
		result = "BURNED"
	elif worst >= 30.0:
		result = "NOISY"
	debrief_requested.emit({
		"result": result,
		"cover_story": cover_story,
		"exposure": exposure.duplicate(),
		"time_left": mission_time_left,
		"flags": flags.duplicate(),
	})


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
