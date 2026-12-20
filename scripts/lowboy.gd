extends Node3D
## The Army lowboy: drives up the cleared lane, takes the craft, drives out.
## Witnesses said the truck struggled to climb the field with its load.

signal arrived
signal departed

@export var start_point := Vector3(0, 0, -80)
@export var load_point := Vector3(0, 0, -9)
@export var drive_in_time := 18.0
@export var drive_out_time := 24.0

@onready var bed: Node3D = $Bed
@onready var headlights: Node3D = $Headlights


func _ready() -> void:
	position = start_point
	visible = false


func arrive() -> void:
	visible = true
	var tw := create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tw.tween_property(self, "position", load_point, drive_in_time)
	tw.finished.connect(func() -> void: arrived.emit())


func depart() -> void:
	# Loaded and slow: a small judder sells the weight.
	var tw := create_tween()
	tw.tween_property(self, "position", start_point, drive_out_time).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.parallel().tween_method(func(t: float) -> void: bed.rotation.z = sin(t * 40.0) * 0.01, 0.0, 1.0, drive_out_time)
	tw.finished.connect(func() -> void: departed.emit())
