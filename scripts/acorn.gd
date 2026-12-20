extends StaticBody3D
## The Kecksburg object. Disturbs electronics nearby and can be documented.

@export var interference_radius := 14.0
@export var prompt := "Photograph and log the object [E]"

var documented := false
@onready var arc_light: OmniLight3D = $ArcLight


func _process(_delta: float) -> void:
	# Intermittent blue arcing, as one witness described.
	arc_light.light_energy = 3.0 if randf() < 0.04 else 0.0
	for p in get_tree().get_nodes_in_group("player"):
		var d: float = global_position.distance_to(p.global_position)
		p.interference = clampf(1.0 - d / interference_radius, 0.0, 1.0)


func interact(_by: Node) -> void:
	if not documented:
		documented = true
		prompt = "Radio for the lowboy and set the cover story [E]"
		GameState.set_prompt(prompt)
		print("Acorn documented with %.0f seconds left" % GameState.mission_time_left)
		return
	var watching := get_tree().get_nodes_in_group("civilians").size()
	var body := "The object is photographed and logged. The lowboy is on its way up Meteor Road.\nCivilians still in the woods: %d.\n\nWhat goes out to the State Police and the press tonight?" % watching
	GameState.request_choice("COVER STORY", body, [
		{"label": "A meteor came down. The search found nothing.", "effects": {&"public": 4.0 * watching}},
		{"label": "Debris from a Soviet satellite. Classified.", "effects": {&"foreign": 30.0, &"press": 10.0}},
		{"label": "An Air Force training exercise. Restricted area.", "effects": {&"agencies": 20.0, &"public": 2.0 * watching}},
	], _on_cover_story)


func _on_cover_story(index: int) -> void:
	var stories := ["Meteor; no object recovered", "Soviet satellite debris", "Air Force training exercise"]
	GameState.finish_mission(stories[index])
