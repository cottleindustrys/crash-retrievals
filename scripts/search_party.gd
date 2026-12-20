extends Node3D
## Sends groups of volunteer firemen into the woods on a schedule,
## like the search for a "downed aircraft" on 9 December 1965.

@export var fireman_scene: PackedScene
@export var target_path: NodePath
## Seconds after mission start that each group arrives.
@export var arrival_times: Array[float] = [20.0, 120.0, 260.0]
@export var group_size := 3
@export var spawn_radius := 60.0
@export var reporter_scene: PackedScene
## Seconds after mission start that the radio reporter arrives. Negative = never.
@export var reporter_time := 75.0
@export var bluebook_scene: PackedScene
## Seconds after mission start that the Blue Book team arrives. Negative = never.
@export var bluebook_time := 210.0

var _elapsed := 0.0
var _next := 0
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	_rng.seed = 1209


func _process(delta: float) -> void:
	_elapsed += delta
	if reporter_scene and reporter_time >= 0.0 and _elapsed >= reporter_time:
		reporter_time = -1.0
		_spawn_one(reporter_scene, Vector3(-spawn_radius, 0.1, 10))
		print("The reporter reached the woods")
	if bluebook_scene and bluebook_time >= 0.0 and _elapsed >= bluebook_time:
		bluebook_time = -1.0
		for i in 3:
			_spawn_one(bluebook_scene, Vector3(10 + i * 1.5, 0.1, spawn_radius))
		print("Blue Book team from Oakdale arrived")
	if _next < arrival_times.size() and _elapsed >= arrival_times[_next]:
		_spawn_group()
		_next += 1


func _spawn_group() -> void:
	var target := get_node_or_null(target_path) as Node3D
	var angle := _rng.randf() * TAU
	var base := Vector3(cos(angle), 0, sin(angle)) * spawn_radius
	for i in group_size:
		var f := fireman_scene.instantiate()
		f.target = target
		add_child(f)
		f.global_position = base + Vector3(_rng.randf_range(-3, 3), 0.1, _rng.randf_range(-3, 3))
	print("Search party %d entered the woods" % (_next + 1))


func _spawn_one(scene: PackedScene, pos: Vector3) -> Node:
	var n := scene.instantiate()
	n.target = get_node_or_null(target_path) as Node3D
	add_child(n)
	n.global_position = pos
	return n
