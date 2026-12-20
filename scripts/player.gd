extends CharacterBody3D
## First-person controller: walk, sprint, mouse look, flashlight, interact.

@export var walk_speed := 3.2
@export var sprint_speed := 5.5
@export var mouse_sensitivity := 0.0025
@export var gravity := 9.8

@onready var head: Node3D = $Head
@onready var flashlight: SpotLight3D = $Head/Flashlight
@onready var ray: RayCast3D = $Head/InteractRay

var flashlight_base_energy := 0.0
## 0 = normal, 1 = fully disturbed by the craft. Set by the acorn.
var interference := 0.0


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	flashlight_base_energy = flashlight.light_energy


func _unhandled_input(event: InputEvent) -> void:
	if GameState.in_dialogue:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clampf(head.rotation.x, deg_to_rad(-85), deg_to_rad(85))
	elif event.is_action_pressed("flashlight"):
		flashlight.visible = not flashlight.visible
	elif event.is_action_pressed("pause"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
	elif event.is_action_pressed("interact"):
		var target := _current_interactable()
		if target:
			target.interact(self)


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	var input := Vector2.ZERO
	if not GameState.in_dialogue:
		input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var dir := (transform.basis * Vector3(input.x, 0, input.y)).normalized()
	var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	move_and_slide()
	_update_flashlight()
	var target := _current_interactable()
	GameState.set_prompt(target.prompt if target else "")


func _current_interactable() -> Node:
	if ray.is_colliding():
		var n: Node = ray.get_collider()
		while n and not n.has_method("interact"):
			n = n.get_parent()
		return n
	return null


func _update_flashlight() -> void:
	# Near the craft the flashlight dims and stutters.
	if interference <= 0.01:
		flashlight.light_energy = flashlight_base_energy
		return
	var flicker := 1.0 if randf() > interference * 0.35 else randf_range(0.05, 0.4)
	flashlight.light_energy = flashlight_base_energy * lerpf(1.0, 0.35, interference) * flicker
