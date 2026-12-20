extends SceneTree
## Headless test: firemen arrive, raise Exposure near the craft, and leave when ordered.

func _initialize():
	_run()

func _run():
	var gs = root.get_node("GameState")
	var main = load("res://scenes/main.tscn").instantiate()
	var times: Array[float] = [0.1]
	main.get_node("SearchParty").arrival_times = times
	root.add_child(main)
	var party = main.get_node("SearchParty")
	await create_timer(0.3).timeout
	print("firemen spawned: ", party.get_child_count())
	for f in party.get_children():
		f.global_position = Vector3(5, 0.1, 5)
	await create_timer(1.0).timeout
	print("public exposure after 1s near craft: ", snapped(gs.exposure[&"public"], 0.1))
	for f in party.get_children():
		f.interact(null)
	await create_timer(0.1).timeout
	var before = gs.exposure[&"public"]
	await create_timer(0.5).timeout
	print("exposure stopped rising after order: ", is_equal_approx(before, gs.exposure[&"public"]))
	quit()
