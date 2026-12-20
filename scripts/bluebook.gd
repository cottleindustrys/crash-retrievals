extends "res://scripts/civilian.gd"
## Project Blue Book's three-man team from the 662nd Radar Squadron, Oakdale.
## Cleared Air Force investigators, but not for this. The record says they found nothing.


func _ready() -> void:
	super._ready()
	meter = &"agencies"
	exposure_per_second = 4.0
	walk_speed = 1.7
	prompt = "Speak to the Blue Book officer [E]"


func interact(_by: Node) -> void:
	if state == State.LEAVING:
		return
	var body := "A captain from the 662nd Radar Squadron at Oakdale, with two airmen. \"Project Blue Book. Wright-Patterson wants a report on the fireball. Where's the impact point?\""
	GameState.request_choice("PROJECT BLUE BOOK", body, [
		{"label": "Show him your orders. Send his team to search the far ridge.", "effects": {&"agencies": 6.0}, "flag": &"bluebook_misdirected"},
		{"label": "Hand him a bag of radar chaff \"recovered from the impact area\".", "effects": {&"agencies": 3.0}, "flag": &"bluebook_chaff"},
		{"label": "Let them inspect the site. They're Air Force too.", "effects": {&"agencies": 35.0}, "flag": &"bluebook_saw_it"},
	], _on_choice)


func _on_choice(index: int) -> void:
	if index == 2:
		see_distance = 0.0  # already seen; stops adding exposure
	for m in get_tree().get_nodes_in_group("bluebook"):
		m.state = State.LEAVING
		m.prompt = ""
