extends StaticBody3D
## The Kecksburg object. Disturbs electronics nearby, and drives the recovery:
## document -> call the lowboy -> rig and lift -> drive out -> cover story.

enum Stage { UNDOCUMENTED, DOCUMENTED, WAITING_TRUCK, READY_TO_RIG, LIFTING, LEAVING, DONE }

@export var interference_radius := 14.0
@export var lowboy_path: NodePath
@export var lift_time := 8.0

var stage := Stage.UNDOCUMENTED
var prompt := "Photograph and log the object [E]"
## Rises while the object is being moved: brighter arcs, worse interference.
var agitation := 0.0

@onready var arc_light: OmniLight3D = $ArcLight
@onready var lowboy := get_node_or_null(lowboy_path)


func _process(_delta: float) -> void:
	# Intermittent blue arcing, as Bill Bush described.
	arc_light.light_energy = (3.0 + agitation * 4.0) if randf() < 0.04 + agitation * 0.2 else 0.0
	var radius := interference_radius * (1.0 + agitation)
	for p in get_tree().get_nodes_in_group("player"):
		var d: float = global_position.distance_to(p.global_position)
		p.interference = clampf(1.0 - d / radius, 0.0, 1.0)


func interact(_by: Node) -> void:
	match stage:
		Stage.UNDOCUMENTED:
			stage = Stage.DOCUMENTED
			_set_prompt("Radio for the lowboy [E]")
			print("Acorn documented with %.0f seconds left" % GameState.mission_time_left)
		Stage.DOCUMENTED:
			stage = Stage.WAITING_TRUCK
			_set_prompt("The lowboy is coming up Meteor Road... keep the woods clear")
			if lowboy:
				lowboy.arrived.connect(_on_truck_arrived, CONNECT_ONE_SHOT)
				lowboy.arrive()
			else:
				_on_truck_arrived()
		Stage.READY_TO_RIG:
			_lift()


func _on_truck_arrived() -> void:
	stage = Stage.READY_TO_RIG
	_set_prompt("Rig the object onto the lowboy [E]")


func _lift() -> void:
	stage = Stage.LIFTING
	_set_prompt("")
	$Collision.disabled = true
	var dest: Vector3 = lowboy.get_node("Bed/LoadPoint").global_position if lowboy else global_position + Vector3.UP * 2.0
	var tw := create_tween()
	tw.tween_property(self, "agitation", 1.0, lift_time * 0.3)
	tw.parallel().tween_property(self, "global_position", global_position + Vector3.UP * 1.5, lift_time * 0.3)
	tw.tween_property(self, "global_position", dest, lift_time * 0.5).set_trans(Tween.TRANS_SINE)
	tw.parallel().tween_property(self, "global_rotation", Vector3.ZERO, lift_time * 0.5)
	tw.tween_property(self, "agitation", 0.3, lift_time * 0.2)
	tw.finished.connect(_on_loaded)


func _on_loaded() -> void:
	if lowboy:
		reparent(lowboy.get_node("Bed"))
		lowboy.get_node("Bed/Tarp").visible = true
		hide()  # under the tarp now
		stage = Stage.LEAVING
		lowboy.departed.connect(_ask_cover_story, CONNECT_ONE_SHOT)
		lowboy.depart()
	else:
		_ask_cover_story()


func _ask_cover_story() -> void:
	stage = Stage.DONE
	var watching := get_tree().get_nodes_in_group("civilians").size()
	var body := "The lowboy is clear of the woods, under tarp, heading for Lockbourne.\nCivilians still in the woods: %d.\n\nWhat goes out to the State Police and the press tonight?" % watching
	GameState.request_choice("COVER STORY", body, [
		{"label": "A meteor came down. The search found nothing.", "effects": {&"public": 4.0 * watching}},
		{"label": "Debris from a Soviet satellite. Classified.", "effects": {&"foreign": 30.0, &"press": 10.0}},
		{"label": "An Air Force training exercise. Restricted area.", "effects": {&"agencies": 20.0, &"public": 2.0 * watching}},
	], _on_cover_story)


func _on_cover_story(index: int) -> void:
	var stories := ["Meteor; no object recovered", "Soviet satellite debris", "Air Force training exercise"]
	GameState.finish_mission(stories[index])


func _set_prompt(text: String) -> void:
	prompt = text
	GameState.set_prompt(text)
