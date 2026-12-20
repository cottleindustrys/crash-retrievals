extends Node3D
## Greybox for the Kecksburg woods: scatters placeholder trees with a fixed seed.

@export var tree_count := 260
@export var area := 70.0
@export var clearing_radius := 9.0


func _ready() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 1965
	var trunk_mat := StandardMaterial3D.new()
	trunk_mat.albedo_color = Color(0.16, 0.12, 0.09)
	var trees := $Trees
	for i in tree_count:
		var pos := Vector3(rng.randf_range(-area, area), 0, rng.randf_range(-area, area))
		if pos.length() < clearing_radius:
			continue
		if absf(pos.x) < 5.0 and pos.z < 0.0:
			continue  # the lane the lowboy drives up
		var h := rng.randf_range(9.0, 16.0)
		var trunk := CSGCylinder3D.new()
		trunk.radius = rng.randf_range(0.18, 0.4)
		trunk.height = h
		trunk.material = trunk_mat
		trunk.use_collision = true
		trunk.position = pos + Vector3(0, h / 2.0, 0)
		trees.add_child(trunk)
