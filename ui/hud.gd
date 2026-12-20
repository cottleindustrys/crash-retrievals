extends CanvasLayer
## HUD: interaction prompt, mission clock, Exposure meters, choice panel and the after-action file.

@onready var prompt_label: Label = $Prompt
@onready var clock_label: Label = $Clock
@onready var exposure_label: Label = $Exposure

var _choice_panel: PanelContainer
var _choice_title: Label
var _choice_body: Label
var _choice_buttons: VBoxContainer
var _debrief_panel: PanelContainer
var _debrief_text: RichTextLabel


func _ready() -> void:
	GameState.prompt_changed.connect(func(t: String) -> void: prompt_label.text = t)
	GameState.choice_requested.connect(_show_choice)
	GameState.choice_closed.connect(func() -> void: _choice_panel.hide())
	GameState.debrief_requested.connect(_show_debrief)
	_build_choice_panel()
	_build_debrief_panel()


func _process(_delta: float) -> void:
	var t := int(GameState.mission_time_left)
	clock_label.text = "%02d:%02d" % [t / 60, t % 60]
	var lines := PackedStringArray()
	for m in GameState.METERS:
		lines.append("%s  %3d" % [String(m).to_upper(), int(GameState.exposure[m])])
	exposure_label.text = "EXPOSURE\n" + "\n".join(lines)


func _make_panel(width: float) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.custom_minimum_size = Vector2(width, 0)
	panel.position = Vector2(-width / 2.0, -180)
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.92, 0.89, 0.8, 0.97)  # typewriter paper
	style.set_content_margin_all(24)
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)
	panel.hide()
	return panel


func _build_choice_panel() -> void:
	_choice_panel = _make_panel(720)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	_choice_panel.add_child(box)
	_choice_title = Label.new()
	_choice_title.add_theme_color_override("font_color", Color(0.45, 0.08, 0.06))
	box.add_child(_choice_title)
	_choice_body = Label.new()
	_choice_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_choice_body.add_theme_color_override("font_color", Color(0.1, 0.1, 0.1))
	box.add_child(_choice_body)
	_choice_buttons = VBoxContainer.new()
	box.add_child(_choice_buttons)


func _show_choice(title: String, body: String, labels: PackedStringArray) -> void:
	_choice_title.text = title
	_choice_body.text = body
	for c in _choice_buttons.get_children():
		c.queue_free()
	for i in labels.size():
		var b := Button.new()
		b.text = "%d.  %s" % [i + 1, labels[i]]
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		b.pressed.connect(GameState.resolve_choice.bind(i))
		_choice_buttons.add_child(b)
	_choice_panel.show()


func _build_debrief_panel() -> void:
	_debrief_panel = _make_panel(760)
	_debrief_text = RichTextLabel.new()
	_debrief_text.bbcode_enabled = true
	_debrief_text.fit_content = true
	_debrief_text.add_theme_color_override("default_color", Color(0.1, 0.1, 0.1))
	_debrief_panel.add_child(_debrief_text)


func _show_debrief(report: Dictionary) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var e: Dictionary = report["exposure"]
	var t := int(report["time_left"])
	var f: Dictionary = report["flags"]
	var notes := PackedStringArray()
	if f.get(&"film_taken", false):
		notes.append("Reporter's film and tape recovered.")
	if f.get(&"reporter_steered", false):
		notes.append("Reporter referred to the Army. Expect a softened broadcast.")
	if f.get(&"reporter_stayed", false):
		notes.append("Reporter remained on scene. Broadcast content unknown.")
	if f.get(&"bluebook_chaff", false):
		notes.append("Blue Book team accepted radar chaff as impact debris. Expect the case filed as a meteor.")
	if f.get(&"bluebook_misdirected", false):
		notes.append("Blue Book team searched the far ridge and found nothing.")
	if f.get(&"bluebook_saw_it", false):
		notes.append("Blue Book officers viewed the object. Wright-Patterson will ask questions.")
	_debrief_text.text = """[b]AFTER-ACTION FILE — TOP SECRET[/b]
Kecksburg, Westmoreland County, Pennsylvania · 9 December 1965

[b]RESULT:[/b] %s
[b]Official statement:[/b] "%s."
[b]Time remaining on arrival of main body:[/b] %02d:%02d

Exposure — public %d · press %d · other agencies %d · foreign intelligence %d
%s

[color=#555]Attached in error:[/color]
[i]FREIGHT INVOICE No. 65-1209. Lowboy, Army, 35 ft, one (1) item, covered. Onward to Lockbourne AFB, Ohio.
Bill to: Fürstliche Handels-Anstalt, Vaduz, Liechtenstein.[/i]""" % [
		report["result"], report["cover_story"], t / 60, t % 60,
		int(e[&"public"]), int(e[&"press"]), int(e[&"agencies"]), int(e[&"foreign"]),
		"\n".join(notes)]
	_debrief_panel.show()
