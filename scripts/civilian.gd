extends CharacterBody3D
## A volunteer fireman searching for the "downed aircraft".
## Walks toward the craft. If he gets close enough to see it, Exposure rises
## until the player orders him out.

enum State { SEARCHING, WATCHING, LEAVING }

@export var walk_speed := 1.4
@export var see_distance := 11.0
@export var exposure_per_second := 1.5
@export var meter: StringName = &"public"

var state := State.SEARCHING
var target: Node3D
var home := Vector3.ZERO
var prompt := "Order him out of the area [E]"
var _sweep := 0.0

@onready var torch: SpotLight3D = $Torch


func _ready() -> void:
	home = global_position
	_sweep = randf() * TAU


func _physics_process(delta: float) -> void:
	var goal := home if state == State.LEAVING else (target.global_position if target else home)
	var to_goal := goal - global_position
	to_goal.y = 0.0
	var dist := to_goal.length()

	if state == State.LEAVING and dist < 1.5:
		queue_free()
		return

	if state != State.LEAVING and target and dist < see_distance:
		state = State.WATCHING
		GameState.add_exposure(meter, exposure_per_second * delta)

	var stop_at := 0.0 if state == State.LEAVING else see_distance * 0.6
	if dist > stop_at:
		var dir := to_goal / dist
		velocity.x = dir.x * walk_speed
		velocity.z = dir.z * walk_speed
		look_at(global_position + dir, Vector3.UP)
	else:
		velocity.x = 0.0
		velocity.z = 0.0
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	move_and_slide()

	# Flashlight sweeps side to side while searching.
	_sweep += delta * 1.3
	torch.rotation.y = sin(_sweep) * 0.5 if state == State.SEARCHING else 0.0


func interact(_by: Node) -> void:
	if state == State.LEAVING:
		return
	state = State.LEAVING
	prompt = ""
	GameState.set_prompt("")
