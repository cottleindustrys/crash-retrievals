extends "res://scripts/civilian.gd"
## The local radio newsman (a composite, based on WHJB's John Murphy).
## Every second he watches the craft raises the press meter. Talking to him opens a choice.


func _ready() -> void:
	super._ready()
	meter = &"press"
	exposure_per_second = 3.0
	walk_speed = 1.8
	prompt = "Talk to the reporter [E]"


func interact(_by: Node) -> void:
	if state == State.LEAVING:
		return
	var body := "A man with a tape recorder and a camera. \"Murphy, radio news. A lady called in a fire in the woods. What came down out here, soldier?\""
	GameState.request_choice("THE REPORTER", body, [
		{"label": "\"Meteor. Nothing here but a hole. Get your information from the Army.\"", "effects": {&"press": 8.0}, "flag": &"reporter_steered"},
		{"label": "Take his film and tape, then escort him out.", "effects": {&"press": 4.0, &"public": 6.0}, "flag": &"film_taken"},
		{"label": "Let him stay. He'll see nothing if we move fast.", "effects": {&"press": 25.0}, "flag": &"reporter_stayed"},
	], _on_choice)


func _on_choice(index: int) -> void:
	if index == 2:
		prompt = ""
		return
	state = State.LEAVING
	prompt = ""
