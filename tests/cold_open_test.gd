extends SceneTree
## Headless test: the cold open runs, holds the clock, then hands control to the player.

func _initialize():
	_run()

func _run():
	var gs = root.get_node("GameState")
	var main = load("res://scenes/main.tscn").instantiate()
	main.get_node("ColdOpen").duration = 1.0
	root.add_child(main)
	await create_timer(0.3).timeout
	print("during: clock_running=", gs.clock_running, " input_locked=", gs.in_dialogue)
	await create_timer(1.2).timeout
	print("after: clock_running=", gs.clock_running, " input_locked=", gs.in_dialogue, " player_cam=", main.get_node("Player/Head/Camera").current)
	quit()
