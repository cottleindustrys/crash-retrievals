extends SceneTree
## Headless test of the whole loop: reporter choice, document the craft, cover story, debrief.

func _initialize():
	_run()

func _run():
	var gs = root.get_node("GameState")
	var main = load("res://scenes/main.tscn").instantiate()
	var party = main.get_node("SearchParty")
	var none: Array[float] = []
	party.arrival_times = none
	party.reporter_time = 0.1
	root.add_child(main)
	var report := {}
	var holder := [report]
	gs.debrief_requested.connect(func(r): holder[0] = r)
	await create_timer(0.3).timeout
	var reporter = party.get_child(0)
	print("reporter spawned: ", reporter.name)
	reporter.interact(null)
	print("dialogue open: ", gs.in_dialogue)
	gs.resolve_choice(1)  # take the film
	print("film_taken: ", gs.flags.get(&"film_taken", false), " reporter leaving: ", reporter.state == reporter.State.LEAVING)
	var acorn = main.get_node("Acorn")
	var lowboy = main.get_node("Lowboy")
	lowboy.drive_in_time = 0.3
	lowboy.drive_out_time = 0.3
	acorn.lift_time = 0.3
	acorn.interact(null)  # document
	acorn.interact(null)  # radio for the lowboy
	await create_timer(0.6).timeout
	print("ready to rig: ", acorn.stage == acorn.Stage.READY_TO_RIG)
	acorn.interact(null)  # rig and lift
	await create_timer(1.2).timeout
	print("on the truck: ", acorn.get_parent().name, " dialogue: ", gs.in_dialogue)
	gs.resolve_choice(0)  # meteor
	await process_frame
	print("result: ", holder[0].get("result"), " story: ", holder[0].get("cover_story"))
	print("debrief visible: ", main.get_node("HUD")._debrief_panel.visible)
	quit()
