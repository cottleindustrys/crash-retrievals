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
	if documented:
		return
	documented = true
	prompt = "Object documented"
	GameState.set_prompt(prompt)
	print("Acorn documented with %.0f seconds left" % GameState.mission_time_left)
