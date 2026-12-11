extends CanvasLayer
# Interfata din timpul meciului.

var arena: Arena
var root: Control
var hp_bar: ProgressBar
var hp_label: Label
var timer_label: Label
var goal_label: Label
var score_label: Label
var ammo_label: Label
var weapons_label: RichTextLabel
var feed_box: VBoxContainer
var center_label: Label
var orb_label: Label
var hint_label: Label
var flash: ColorRect
var crosshair: Control
var scope: Control
var hit_mark: Control
var quiz_panel: PanelContainer
var quiz_title: Label
var quiz_body: Label
var pause_panel: PanelContainer
var result_panel: PanelContainer
var current_quiz := {}
var quiz_options: Array = []
var _score_t := 0.0
var _hit_t := 0.0
var _hint_t := 14.0
var _center_t := 0.0

func _lbl(text := "", size := 22, col := Color.WHITE) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	l.add_theme_constant_override("outline_size", 6)
	return l

func _ready() -> void:
	layer = 5
	root = Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = Game.theme_res
	add_child(root)
	flash = ColorRect.new()
	flash.set_anchors_preset(Control.PRESET_FULL_RECT)
	flash.color = Color(0.9, 0.05, 0.05, 0.0)
	flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(flash)
	crosshair = Control.new()
	crosshair.set_anchors_preset(Control.PRESET_CENTER)
	crosshair.mouse_filter = Control.MOUSE_FILTER_IGNORE
	crosshair.draw.connect(func():
		var c := Color(1, 1, 1, 0.9)
		for v in [Vector2(1, 0), Vector2(-1, 0), Vector2(0, 1), Vector2(0, -1)]:
			crosshair.draw_line(v * 6.0, v * 14.0, Color(0, 0, 0, 0.6), 5.0)
			crosshair.draw_line(v * 6.0, v * 14.0, c, 2.5)
		crosshair.draw_circle(Vector2.ZERO, 2.0, c))
	root.add_child(crosshair)
	scope = Control.new()
	scope.set_anchors_preset(Control.PRESET_FULL_RECT)
	scope.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scope.visible = false
	scope.draw.connect(func():
		var sz := scope.size
		var c := sz / 2.0
		var r := minf(sz.x, sz.y) * 0.42
		scope.draw_arc(c, r + 1500.0, 0.0, TAU, 180, Color(0, 0, 0, 1), 3000.0)
		scope.draw_arc(c, r, 0.0, TAU, 120, Color(0, 0, 0, 1), 4.0)
		scope.draw_line(Vector2(c.x - r, c.y), Vector2(c.x + r, c.y), Color(0, 0, 0, 0.85), 2.0)
		scope.draw_line(Vector2(c.x, c.y - r), Vector2(c.x, c.y + r), Color(0, 0, 0, 0.85), 2.0)
		for i in range(1, 6):
			scope.draw_line(Vector2(c.x + i * r / 6.0, c.y - 5), Vector2(c.x + i * r / 6.0, c.y + 5), Color(0, 0, 0, 0.85), 2.0)
			scope.draw_line(Vector2(c.x - i * r / 6.0, c.y - 5), Vector2(c.x - i * r / 6.0, c.y + 5), Color(0, 0, 0, 0.85), 2.0)
			scope.draw_line(Vector2(c.x - 5, c.y + i * r / 6.0), Vector2(c.x + 5, c.y + i * r / 6.0), Color(0, 0, 0, 0.85), 2.0)
		scope.draw_circle(c, 2.5, Color(1, 0.2, 0.2, 1)))
	root.add_child(scope)
	hit_mark = Control.new()
	hit_mark.set_anchors_preset(Control.PRESET_CENTER)
	hit_mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hit_mark.visible = false
	hit_mark.draw.connect(func():
		var c := Color(1, 0.25, 0.2) if hit_mark.get_meta("head", false) == false else Color("fde047")
		for v in [Vector2(1, 1), Vector2(-1, 1), Vector2(1, -1), Vector2(-1, -1)]:
			hit_mark.draw_line(v * 8.0, v * 18.0, c, 3.5))
	root.add_child(hit_mark)
	# sus
	var top := VBoxContainer.new()
	top.set_anchors_preset(Control.PRESET_CENTER_TOP)
	top.position = Vector2(-120, 10)
	top.custom_minimum_size = Vector2(240, 0)
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(top)
	timer_label = _lbl("5:00", 34)
	timer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	top.add_child(timer_label)
	goal_label = _lbl(Game.t("goal") % arena.kill_limit, 18, Color("fcd34d"))
	goal_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	top.add_child(goal_label)
	orb_label = _lbl("", 18, Color("67e8f9"))
	orb_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	top.add_child(orb_label)
	score_label = _lbl("", 18)
	score_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	score_label.position = Vector2(-250, 14)
	score_label.custom_minimum_size = Vector2(240, 0)
	root.add_child(score_label)
	feed_box = VBoxContainer.new()
	feed_box.position = Vector2(16, 14)
	feed_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(feed_box)
	# jos stanga
	var bl := VBoxContainer.new()
	bl.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	bl.position = Vector2(24, -190)
	root.add_child(bl)
	hp_label = _lbl("100", 38, Color("86efac"))
	bl.add_child(hp_label)
	hp_bar = ProgressBar.new()
	hp_bar.custom_minimum_size = Vector2(380, 30)
	hp_bar.show_percentage = false
	var fg := StyleBoxFlat.new()
	fg.bg_color = Color("22c55e")
	fg.set_corner_radius_all(8)
	hp_bar.add_theme_stylebox_override("fill", fg)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0, 0, 0, 0.55)
	bg.set_corner_radius_all(8)
	hp_bar.add_theme_stylebox_override("background", bg)
	bl.add_child(hp_bar)
	# jos dreapta
	ammo_label = _lbl("", 30)
	ammo_label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	ammo_label.position = Vector2(-330, -60)
	ammo_label.custom_minimum_size = Vector2(310, 0)
	ammo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	root.add_child(ammo_label)
	weapons_label = RichTextLabel.new()
	weapons_label.bbcode_enabled = true
	weapons_label.fit_content = true
	weapons_label.scroll_active = false
	weapons_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	weapons_label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	weapons_label.position = Vector2(-250, -330)
	weapons_label.custom_minimum_size = Vector2(230, 0)
	weapons_label.add_theme_font_size_override("normal_font_size", 16)
	weapons_label.add_theme_constant_override("outline_size", 6)
	weapons_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	weapons_label.add_theme_font_size_override("bold_font_size", 18)
	root.add_child(weapons_label)
	center_label = _lbl("", 26, Color("fde68a"))
	center_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	center_label.position = Vector2(-320, 92)
	center_label.custom_minimum_size = Vector2(640, 0)
	center_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	center_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	root.add_child(center_label)
	hint_label = _lbl(Game.t("controls"), 14, Color(1, 1, 1, 0.9))
	hint_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	hint_label.position = Vector2(-300, -62)
	hint_label.custom_minimum_size = Vector2(600, 0)
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	root.add_child(hint_label)
	# quiz
	quiz_panel = PanelContainer.new()
	quiz_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	quiz_panel.position = Vector2(-300, -260)
	quiz_panel.custom_minimum_size = Vector2(600, 0)
	quiz_panel.visible = false
	var qv := VBoxContainer.new()
	quiz_panel.add_child(qv)
	quiz_title = _lbl("", 22, Color("67e8f9"))
	qv.add_child(quiz_title)
	quiz_body = _lbl("", 22)
	quiz_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	qv.add_child(quiz_body)
	root.add_child(quiz_panel)
	_build_pause()
	if arena.survival:
		timer_label.visible = false
		goal_label.visible = false
		score_label.visible = false

func _build_pause() -> void:
	pause_panel = PanelContainer.new()
	pause_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	pause_panel.set_anchors_preset(Control.PRESET_CENTER)
	pause_panel.position = Vector2(-260, -140)
	pause_panel.custom_minimum_size = Vector2(540, 0)
	pause_panel.visible = false
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	pause_panel.add_child(v)
	var ctl := _lbl(Game.t("controls"), 15, Color("cbd5e1"))
	ctl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	ctl.custom_minimum_size = Vector2(520, 0)
	v.add_child(ctl)
	var b1 := Button.new()
	b1.text = Game.t("resume")
	b1.pressed.connect(func(): _toggle_pause(false))
	v.add_child(b1)
	var b2 := Button.new()
	b2.text = Game.t("leave")
	b2.pressed.connect(func():
		get_tree().paused = false
		arena.request_menu.emit())
	v.add_child(b2)
	root.add_child(pause_panel)

func _toggle_pause(p: bool) -> void:
	pause_panel.visible = p
	arena.set_paused(p)

func _input(e: InputEvent) -> void:
	if e is InputEventKey and e.pressed and not e.echo and e.physical_keycode == KEY_ESCAPE and not arena.ended and not arena.shop_open:
		_toggle_pause(not arena.paused_ui)
		get_viewport().set_input_as_handled()

func hitmarker(head: bool) -> void:
	hit_mark.set_meta("head", head)
	hit_mark.visible = true
	hit_mark.queue_redraw()
	_hit_t = 0.15

func flash_damage() -> void:
	flash.color.a = 0.35

func feed(text: String, mine: bool) -> void:
	var l := _lbl(text, 18, Color("fde68a") if mine else Color.WHITE)
	feed_box.add_child(l)
	get_tree().create_timer(5.0).timeout.connect(l.queue_free)
	while feed_box.get_child_count() > 6:
		feed_box.get_child(0).queue_free()
		break

func show_center(text: String, secs := 0.0) -> void:
	center_label.text = text
	_center_t = secs

func show_quiz(qd: Dictionary, opts: Array) -> void:
	current_quiz = qd
	quiz_options = opts.map(func(o): return Game.pick(o))
	var s := Game.pick(qd.q) + "\n"
	for i in 4:
		s += "\n%d)  %s" % [i + 1, quiz_options[i]]
	quiz_title.text = Game.t("quiz_title") + "   (" + Game.t("quiz_hint") + ")"
	quiz_body.text = s
	quiz_panel.visible = true

func show_quiz_result(ok: bool, correct_text: String, fact: Array) -> void:
	quiz_panel.visible = false
	var head: String = Game.t("correct") if ok else Game.t("wrong") % correct_text
	show_center(head + "\n" + Game.pick(fact), 7.0)

func show_results(list: Array) -> void:
	result_panel = PanelContainer.new()
	result_panel.set_anchors_preset(Control.PRESET_CENTER)
	result_panel.position = Vector2(-260, -250)
	result_panel.custom_minimum_size = Vector2(520, 0)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	result_panel.add_child(v)
	var t := _lbl(Game.t("victory"), 36, Color("fcd34d"))
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(t)
	var w := _lbl(Game.t("winner") % list[0].display_name, 26)
	w.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(w)
	var i := 1
	for f in list:
		var col := Color("86efac") if f is Player else Color.WHITE
		v.add_child(_lbl("%d. %s  —  %d / %d" % [i, f.display_name, f.kills, f.deaths], 20, col))
		i += 1
	var b1 := Button.new()
	b1.text = Game.t("play_again")
	b1.pressed.connect(func(): arena.request_restart.emit())
	v.add_child(b1)
	var b2 := Button.new()
	b2.text = Game.t("menu")
	b2.pressed.connect(func(): arena.request_menu.emit())
	v.add_child(b2)
	root.add_child(result_panel)

func _process(delta: float) -> void:
	var p: Player = arena.player
	hp_bar.max_value = p.max_hp
	hp_bar.value = maxf(p.hp, 0.0)
	hp_label.text = "%s ♥ %d" % [Game.t("life"), int(maxf(p.hp, 0.0))]
	var s := arena.time_left
	timer_label.text = "%d:%02d" % [int(s) / 60, int(s) % 60]
	var w := p.weapon()
	if p.reload_left > 0.0:
		ammo_label.text = "%s  %s" % [Game.pick(w.name), Game.t("reloading")]
	else:
		ammo_label.text = Game.pick(w.name) if w.kind == "melee" else "%s   %d / ∞" % [Game.pick(w.name), p.ammo]
	flash.color.a = maxf(0.0, flash.color.a - delta * 0.9)
	var scoped: bool = w.get("scope", false) and Input.is_action_pressed("aim") and p.alive and not p.driving and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED
	if scoped != scope.visible:
		scope.visible = scoped
		crosshair.visible = not scoped
		p.model.visible = not scoped and not p.driving
		scope.queue_redraw()
	if _hit_t > 0.0:
		_hit_t -= delta
		if _hit_t <= 0.0:
			hit_mark.visible = false
	if _center_t > 0.0:
		_center_t -= delta
		if _center_t <= 0.0:
			center_label.text = ""
	if not p.alive:
		center_label.text = Game.t("respawn_in") % int(ceil(p.respawn_t))
	if _hint_t > 0.0:
		_hint_t -= delta
		if _hint_t <= 0.0:
			hint_label.visible = false
	if arena.survival:
		score_label.visible = false
	if arena.orb != null and arena.orb.is_inside_tree():
		orb_label.text = Game.t("orb") % int(p.global_position.distance_to(arena.orb.global_position))
	else:
		orb_label.text = ""
	if arena.quiz_open:
		quiz_title.text = "%s  %d s" % [Game.t("quiz_title"), int(arena.quiz_time)]
	_score_t -= delta
	if _score_t <= 0.0:
		_score_t = 0.4
		_update_side()

func _update_side() -> void:
	var list := arena.fighters.duplicate()
	list.sort_custom(func(a, b): return a.kills > b.kills)
	var txt := ""
	var shown := 0
	for f in list:
		if shown < 5 or f == arena.player:
			txt += "%s%s  %d\n" % ["» " if f == arena.player else "", f.display_name, f.kills]
		shown += 1
	score_label.text = txt
	var wl := ""
	var p: Player = arena.player
	for i in Weapons.LIST.size():
		var nm: String = Game.pick(Weapons.LIST[i].name)
		var key := str(i + 1) if i < 9 else "·"
		if i == p.weapon_idx:
			wl += "[color=#fbbf24][b]%s  %s[/b][/color]\n" % [key, nm]
		else:
			wl += "[color=#e2e8f0]%s  %s[/color]\n" % [key, nm]
	weapons_label.text = wl
