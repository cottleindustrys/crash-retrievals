extends SceneTree
## Headless test: the Blue Book team arrives and leaves together after the chaff choice.

func _initialize():
	_run()

func _run():
	var gs = root.get_node("GameState")
	var main = load("res://scenes/main.tscn").instantiate()
	var party = main.get_node("SearchParty")
	var none: Array[float] = []
	party.arrival_times = none
	party.reporter_time = -1.0
	party.bluebook_time = 0.1
	root.add_child(main)
	await create_timer(0.3).timeout
	var team = get_nodes_in_group("bluebook")
	print("team size: ", team.size())
	team[0].interact(null)
	gs.resolve_choice(1)
	print("chaff flag: ", gs.flags.get(&"bluebook_chaff", false), " all leaving: ", team.all(func(m): return m.state == m.State.LEAVING))
	quit()
