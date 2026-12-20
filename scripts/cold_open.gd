extends Node3D
## Cold open, 16:44, 9 December 1965: the fireball crosses the sky over the ridges,
## slows, turns about 25 degrees (as witnesses and later analysis claimed) and drops into the woods.
## Skippable with E. Dusk fades to night as it ends.

@export var enabled := true
@export var duration := 12.0
@export var environment_path: NodePath
@export var player_path: NodePath

@onready var cam: Camera3D = $Camera
@onready var fireball: Node3D = $Fireball
@onready var overlay: CanvasLayer = $Overlay
@onready var title: Label = $Overlay/Title
@onready var fade: ColorRect = $Overlay/Fade

const DUSK := Color(0.32, 0.2, 0.16)
const NIGHT := Color(0.02, 0.025, 0.04)

var _t := 0.0
var _running := false
var _env: Environment


func _ready() -> void:
	var we := get_node_or_null(environment_path) as WorldEnvironment
	_env = we.environment if we else null
	if not enabled:
		_finish(false)
		return
	_running = true
	GameState.clock_running = false
	GameState.in_dialogue = true
	cam.current = true
	if _env:
		_env.background_color = DUSK
	title.modulate.a = 0.0
	fade.color.a = 0.0


## Path: west to east high over Ohio, a turn and a slowdown, then down into the woods.
func _fireball_pos(u: float) -> Vector3:
	var a := Vector3(-600, 320, -260)
	var turn := Vector3(-160, 140, -150)
	var impact := Vector3(0, 1, 0)
	if u < 0.55:
		return a.lerp(turn, u / 0.55)
	var k := (u - 0.55) / 0.45
	k = k * k * (3.0 - 2.0 * k)  # it slows before it drops
	return turn.lerp(impact, k)


func _process(delta: float) -> void:
	if not _running:
		return
	_t += delta
	var u := clampf(_t / (duration * 0.75), 0.0, 1.0)
	fireball.global_position = _fireball_pos(u)
	fireball.visible = u < 1.0
	cam.look_at(fireball.global_position.lerp(Vector3.ZERO, 0.25), Vector3.UP)
	# Impact thump: a short camera shake.
	if u >= 1.0 and _t < duration * 0.75 + 0.6:
		cam.h_offset = randf_range(-0.15, 0.15)
		cam.v_offset = randf_range(-0.15, 0.15)
	else:
		cam.h_offset = 0.0
		cam.v_offset = 0.0
	if _env:
		_env.background_color = DUSK.lerp(NIGHT, clampf(_t / duration, 0.0, 1.0))
	var ft := _t - duration * 0.78
	title.modulate.a = clampf(ft / 0.8, 0.0, 1.0) if ft < 2.0 else clampf(1.0 - (ft - 2.0), 0.0, 1.0)
	fade.color.a = clampf((_t - (duration - 1.0)) / 1.0, 0.0, 1.0)
	if _t >= duration:
		_finish(true)


func _unhandled_input(event: InputEvent) -> void:
	if _running and event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		_finish(true)


func _finish(_played: bool) -> void:
	_running = false
	fireball.visible = false
	overlay.visible = false
	if _env:
		_env.background_color = NIGHT
	var player := get_node_or_null(player_path)
	if player:
		player.get_node("Head/Camera").current = true
	GameState.in_dialogue = false
	GameState.clock_running = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
