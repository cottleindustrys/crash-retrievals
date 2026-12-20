extends SceneTree
var frames := 0
var main
func _initialize():
	main = load("res://scenes/main.tscn").instantiate()
	root.add_child(main)
func _process(_d):
	frames += 1
	if frames == 5:
		var p = main.get_node("Player")
		p.global_position = Vector3(0, 0, 3)
	if frames == 10:
		var p = main.get_node("Player")
		print("trees=", main.get_node("Trees").get_child_count(), " interference=", snapped(p.interference, 0.01), " actions=", InputMap.has_action("interact"))
		main.get_node("Acorn").interact(p)
		print("documented=", main.get_node("Acorn").documented)
		quit()
	return false
