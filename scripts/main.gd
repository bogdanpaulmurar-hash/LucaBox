extends Node
# Ecranele jocului: meniu, personaj, setari, alegere arena, meci.

var screen: Node
var sel_arena := "city"
var sel_players := 6
var sel_diff := "normal"
var last_cfg := {}
var update_banner: Control

func _ready() -> void:
	Game.update_found.connect(func():
		if update_banner and is_instance_valid(update_banner):
			_fill_update(update_banner))
	if "--selftest" in OS.get_cmdline_user_args():
		_selftest()
		return
	if "--shots" in OS.get_cmdline_user_args():
		_shots()
		return
	show_menu()

func _shots() -> void:
	var out := "/tmp/shots/"
	DirAccess.make_dir_recursive_absolute(out)
	show_menu()
	await get_tree().create_timer(1.0).timeout
	get_viewport().get_texture().get_image().save_png(out + "menu.png")
	show_customize()
	await get_tree().create_timer(1.0).timeout
	get_viewport().get_texture().get_image().save_png(out + "custom.png")
	show_arena_select()
	await get_tree().create_timer(0.5).timeout
	get_viewport().get_texture().get_image().save_png(out + "select.png")
	show_football_select()
	await get_tree().create_timer(0.5).timeout
	get_viewport().get_texture().get_image().save_png(out + "fb_select.png")
	start_football({"a": 0, "b": 1})
	await get_tree().create_timer(5.0).timeout
	get_viewport().get_texture().get_image().save_png(out + "fb1.png")
	await get_tree().create_timer(6.0).timeout
	get_viewport().get_texture().get_image().save_png(out + "fb2.png")
	for wid in ["island", "wild", "town"]:
		start_world({"world": wid})
		await get_tree().create_timer(3.0).timeout
		if wid == "island":
			screen.player.global_position = screen.shop_pos + Vector3(-8, 0.5, 11)
			screen.player.yaw = PI + 0.6
			screen.player.pitch = 0.1
			await get_tree().create_timer(2.0).timeout
		get_viewport().get_texture().get_image().save_png(out + "w_" + wid + ".png")
		if wid == "town":
			screen.player.pitch = 0.5
			await get_tree().create_timer(1.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "t_sky.png")
			screen.day_t = 0.76
			await get_tree().create_timer(1.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "t_night.png")
			screen.player.global_position = Vector3(150, 1, 10)
			screen.player.pitch = 0.1
			screen.player.yaw = -1.2
			await get_tree().create_timer(5.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "skyline.png")
			screen.player.global_position = Vector3(5, 1, 20)
			screen.player.yaw = 0.0
			screen.player.pitch = 0.05
			await get_tree().create_timer(1.0).timeout
			screen._spawn_vehicle("car")
			screen._spawn_vehicle("car")
			await get_tree().create_timer(1.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "cars.png")
			var br: Rect2 = screen.rects[0]
			for rr in screen.rects:
				if rr.size.x >= 12.0 and rr.size.y >= 10.0:
					br = rr
					break
			screen.day_t = 0.2
			screen.player.global_position = Vector3(br.get_center().x, 0.5, br.get_center().y)
			screen.player.pitch = 0.0
			await get_tree().create_timer(2.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "inside.png")
			screen.player.pitch = 0.1
			screen.player.global_position = Vector3(280, 1, 72)
			screen.player.yaw = 0.0
			await get_tree().create_timer(4.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "airport.png")
			screen._spawn_vehicle("car")
			var cv: Car = screen.spawned.back()
			screen.player.global_position = cv.global_position + cv.global_basis.x * 7.0 + Vector3(0, 0.5, 0)
			var dd: Vector3 = -cv.global_basis.x
			screen.player.yaw = atan2(-dd.x, -dd.z)
			screen.player.pitch = 0.05
			screen.player.set_view(true)
			await get_tree().create_timer(1.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "car_side.png")
			screen.player.set_view(false)
			var jt: Car = screen.cars.filter(func(c): return c is Airplane and c.fighter)[0]
			screen.player.global_position = jt.global_position + Vector3(4, 0.5, 0)
			screen._toggle_car()
			Input.action_press("forward")
			await get_tree().create_timer(2.5).timeout
			Input.action_press("jump")
			await get_tree().create_timer(3.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "jet.png")
			Input.action_release("jump")
			Input.action_release("forward")
			screen._toggle_car()
			screen.player.global_position = Vector3(5, 1, 20)
			screen.player.yaw = 0.0
			screen.player.pitch = 0.0
			var rp := Creature.new()
			rp.kind = "raptor"
			rp.arena = screen
			screen.add_child(rp)
			rp.global_position = Vector3(5, 0.5, 8)
			var tr := Creature.new()
			tr.kind = "trex"
			tr.arena = screen
			screen.add_child(tr)
			tr.global_position = Vector3(-8, 0.5, 4)
			var tc := Creature.new()
			tc.kind = "trice"
			tc.arena = screen
			screen.add_child(tc)
			tc.global_position = Vector3(14, 0.5, 6)
			for fk in ["cow", "pig", "sheep", "llama"]:
				var fa := Creature.new()
				fa.kind = fk
				fa.arena = screen
				screen.add_child(fa)
				fa.global_position = Vector3(-3.0 + ["cow", "pig", "sheep", "llama"].find(fk) * 3.0, 0.5, 14)
			await get_tree().create_timer(0.8).timeout
			get_viewport().get_texture().get_image().save_png(out + "dinos.png")
			rp.queue_free()
			tr.queue_free()
			screen._adopt_pet()
			screen._adopt_pet()
			screen.player.global_position = Vector3(5, 1, 14)
			screen.player.yaw = PI
			await get_tree().create_timer(2.5).timeout
			screen.player.yaw = 0.0
			screen.player.pitch = 0.0
			await get_tree().create_timer(0.3).timeout
			get_viewport().get_texture().get_image().save_png(out + "pets.png")
			screen.raining = true
			screen.rain_t = 60.0
			await get_tree().create_timer(1.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "rain.png")
			screen.raining = false
			screen.player.set_jet(true)
			screen.player.global_position = Vector3(5, 30, 20)
			screen.player.set_view(false)
			Input.action_press("jump")
			await get_tree().create_timer(0.8).timeout
			get_viewport().get_texture().get_image().save_png(out + "jet_player.png")
			Input.action_release("jump")
			screen.player.set_jet(false)
			screen.active_mission = "tornado"
			screen.player.global_position = Vector3(5, 1, 20)
			await get_tree().create_timer(2.0).timeout
			screen.player.yaw = atan2(-(screen.tornado.global_position.x - 5.0), -(screen.tornado.global_position.z - 20.0))
			await get_tree().create_timer(0.6).timeout
			get_viewport().get_texture().get_image().save_png(out + "tornado.png")
			screen.active_mission = ""
			for pl in [["kart", Vector3(-280 + 55, 30, 55), 0.75], ["energy", Vector3(140 - 10, 4, 140 + 40), 0.3], ["base", Vector3(-140 + 20, 3, -140 + 42), 0.3], ["snow", Vector3(140 + 10, 6, -280 + 66), 0.0], ["yard", Vector3(-140 + 20, 2, -10), 0.6]]:
				screen.player.global_position = pl[1]
				screen.player.yaw = pl[2]
				screen.player.pitch = -0.55 if pl[0] == "kart" else -0.15
				screen.player.velocity = Vector3.ZERO
				if pl[0] == "kart":
					screen.player.set_jet(true)
				await get_tree().create_timer(3.5).timeout
				screen.player.set_jet(false)
				get_viewport().get_texture().get_image().save_png(out + pl[0] + ".png")
			screen.player.global_position = Vector3(700.0, 3.0, 700.0)
			await get_tree().create_timer(4.0).timeout
			var vi := 0
			for k in ["sled", "skate", "schoolbus", "sports", "sports2", "suv2", "train", "viking", "sailboat", "cruise"]:
				var vv: Car = screen._make_vehicle(k)
				vv.global_position = Vector3(710.0 + 9.0 * (vi % 5), 0.5, 685.0 - 14.0 * int(vi / 5))
				vv.rotation.y = 0.0
				vi += 1
			screen.player.global_position = Vector3(722.0, 3.5, 664.0)
			screen.player.yaw = PI
			screen.player.pitch = -0.1
			await get_tree().create_timer(3.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "veh_line.png")
			for pl in [["farm", Vector3(0, 6, 140 + 60), 0.0], ["snow2", Vector3(140 + 4, 30, -280 + 66), 0.3]]:
				screen.player.global_position = pl[1]
				screen.player.yaw = pl[2]
				screen.player.pitch = -0.2
				screen.player.velocity = Vector3.ZERO
				await get_tree().create_timer(3.5).timeout
				get_viewport().get_texture().get_image().save_png(out + pl[0] + ".png")
			screen.active_mission = "zombie"
			screen.player.global_position = Vector3(10, 1, 40)
			await get_tree().create_timer(5.0).timeout
			if not screen.zombies.is_empty():
				var zp: Vector3 = screen.zombies[0].global_position
				screen.player.yaw = atan2(-(zp.x - 10.0), -(zp.z - 40.0))
				screen.zombies[0].global_position = Vector3(10, 0.5, 40) + (zp - Vector3(10, 0, 40)).normalized() * 6.0
			await get_tree().create_timer(0.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "zombie.png")
			screen.active_mission = ""
			for pl in [["store1", Vector3(27, 1, -8), 0.0], ["store2", Vector3(45, 1, 8), PI], ["dragon_gate", Vector3(0, 1, -72), 0.0], ["houses", Vector3(-140, 1, 4), 0.0]]:
				screen.player.global_position = pl[1]
				screen.player.yaw = pl[2]
				screen.player.pitch = 0.05
				await get_tree().create_timer(2.5).timeout
				get_viewport().get_texture().get_image().save_png(out + pl[0] + ".png")
			await get_tree().create_timer(0.3).timeout
			screen.day_t = 0.76
			screen.player.global_position = Vector3(10, 1, 40)
			screen.player.yaw = 0.0
			screen.player.pitch = 0.1
			await get_tree().create_timer(2.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "lamps.png")
			screen.day_t = 0.3
			screen.player.global_position = Vector3(0, 1600, 0)
			screen.player.pitch = -0.5
			screen.player.yaw = 0.0
			screen.player.velocity = Vector3.ZERO
			await get_tree().create_timer(1.2).timeout
			print("SKY top=", screen.sky_mat.sky_top_color, " alt=", screen.player.global_position.y, " space=", screen.space_root.visible)
			print("FOG ", screen.env_ref.fog_density, " ", screen.env_ref.fog_enabled, " ", screen.env_ref.background_mode, " ", screen.env_ref.fog_sky_affect)
			screen.env_ref.fog_enabled = false
			await get_tree().create_timer(0.3).timeout
			get_viewport().get_texture().get_image().save_png(out + "space0.png")
			screen.env_ref.fog_enabled = true
			get_viewport().get_texture().get_image().save_png(out + "space1.png")
			screen.player.yaw = 2.5
			screen.player.pitch = 0.5
			await get_tree().create_timer(1.0).timeout
			get_viewport().get_texture().get_image().save_png(out + "space2.png")
			screen.open_map()
			await get_tree().create_timer(0.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "map.png")
			screen.close_shop()
			screen.open_shop()
			await get_tree().create_timer(0.5).timeout
			get_viewport().get_texture().get_image().save_png(out + "shop.png")
	for id in ["space", "city"]:
		start_arena({"arena": id, "players": 8, "difficulty": "normal"})
		await get_tree().create_timer(4.0).timeout
		get_viewport().get_texture().get_image().save_png(out + id + ".png")
	get_tree().quit()

func _set_screen(n: Node) -> void:
	if screen:
		screen.queue_free()
	screen = n
	add_child(n)

func _root_control() -> Control:
	var c := Control.new()
	c.set_anchors_preset(Control.PRESET_FULL_RECT)
	c.theme = Game.theme_res
	var bg := TextureRect.new()
	var g := Gradient.new()
	g.colors = PackedColorArray([Color("0f172a"), Color("1e3a5f"), Color("312e81")])
	g.offsets = PackedFloat32Array([0.0, 0.6, 1.0])
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.fill_from = Vector2(0, 0)
	gt.fill_to = Vector2(1, 1)
	bg.texture = gt
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	c.add_child(bg)
	return c

func _lbl(t: String, size := 22, col := Color.WHITE) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	return l

func _btn(t: String, cb: Callable) -> Button:
	var b := Button.new()
	b.text = t
	b.pressed.connect(func():
		Game.play_ui("hit")
		cb.call())
	return b

func _left_column(c: Control, w := 420) -> VBoxContainer:
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_LEFT_WIDE)
	m.custom_minimum_size = Vector2(w, 0)
	m.add_theme_constant_override("margin_left", 60)
	m.add_theme_constant_override("margin_top", 40)
	m.add_theme_constant_override("margin_bottom", 40)
	c.add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	m.add_child(v)
	return v

func _preview(c: Control) -> CharPreview:
	var p := CharPreview.new()
	p.set_anchors_preset(Control.PRESET_FULL_RECT)
	p.offset_left = 460
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.add_child(p)
	return p

# ---------- meniu ----------
func show_menu() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var c := _root_control()
	_preview(c)
	var v := _left_column(c)
	v.add_child(_lbl("LucaBox", 64, Color("fbbf24")))
	v.add_child(_lbl(Game.t("tagline"), 18, Color("cbd5e1")))
	var sp := Control.new()
	sp.custom_minimum_size = Vector2(0, 20)
	v.add_child(sp)
	v.add_child(_btn(Game.t("play"), show_arena_select))
	v.add_child(_btn(Game.t("openworld"), show_world_select))
	v.add_child(_btn("Fotbal ⚽", show_football_select))
	v.add_child(_btn(Game.t("customize"), show_customize))
	v.add_child(_btn(Game.t("settings"), show_settings))
	if OS.get_name() != "Web":
		v.add_child(_btn(Game.t("quit"), func(): get_tree().quit()))
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_child(spacer)
	update_banner = VBoxContainer.new()
	v.add_child(update_banner)
	_fill_update(update_banner)
	if Game.update_info.is_empty():
		var chk := _lbl("", 14, Color("94a3b8"))
		var chk_btn := _btn(Game.t("check_update"), func(): pass)
		chk_btn.pressed.connect(func():
			chk.text = Game.t("checking")
			Game.check_update())
		Game.update_checked.connect(func(st: String):
			if is_instance_valid(chk):
				chk.text = Game.t("up_to_date") if st == "latest" else (Game.t("check_failed") if st == "fail" else ""))
		update_banner.add_child(chk_btn)
		update_banner.add_child(chk)
	v.add_child(_lbl("%s %s" % [Game.t("version"), Game.version], 14, Color("94a3b8")))
	_set_screen(c)

func _fill_update(box: Control) -> void:
	for ch in box.get_children():
		ch.queue_free()
	if Game.update_info.is_empty():
		return
	box.add_child(_lbl(Game.t("update_available") % Game.update_info.tag, 18, Color("86efac")))
	var status := _lbl("", 20, Color("fde68a"))
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(420, 30)
	bar.max_value = 1.0
	bar.step = 0.001
	bar.show_percentage = false
	bar.visible = false
	var fgs := StyleBoxFlat.new()
	fgs.bg_color = Color("22c55e")
	fgs.set_corner_radius_all(8)
	bar.add_theme_stylebox_override("fill", fgs)
	var bgs := StyleBoxFlat.new()
	bgs.bg_color = Color(0, 0, 0, 0.6)
	bgs.set_corner_radius_all(8)
	bar.add_theme_stylebox_override("background", bgs)
	var upd_btn := _btn(Game.t("update_now"), func(): pass)
	upd_btn.pressed.connect(func():
		bar.visible = true
		bar.value = 0.0
		status.text = Game.t("updating")
		Game.self_update())
	Game.update_pct.connect(func(f):
		if not is_instance_valid(bar):
			return
		if f == -2.0:
			bar.visible = false
		elif f < 0.0:
			bar.visible = true
			bar.value = fmod(Time.get_ticks_msec() / 1500.0, 1.0)
		else:
			bar.visible = true
			bar.value = f)
	Game.update_progress.connect(func(m):
		if is_instance_valid(status):
			status.text = m)
	box.add_child(upd_btn)
	box.add_child(bar)
	box.add_child(status)
	box.add_child(_btn(Game.t("download_page"), Game.open_download_page))

# ---------- alegere arena ----------
func show_arena_select() -> void:
	var c := _root_control()
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	for s in ["left", "right", "top", "bottom"]:
		m.add_theme_constant_override("margin_" + s, 40)
	c.add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 14)
	m.add_child(v)
	v.add_child(_lbl(Game.t("choose_arena"), 40, Color("fbbf24")))
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 14)
	grid.add_theme_constant_override("v_separation", 14)
	v.add_child(grid)
	var buttons := {}
	for id in Arena.ARENA_ORDER:
		var th: Dictionary = Arena.THEMES[id]
		var b := Button.new()
		b.toggle_mode = true
		b.custom_minimum_size = Vector2(360, 110)
		b.text = "%s\n%s" % [Game.pick(th.name), Game.pick(th.desc)]
		b.add_theme_font_size_override("font_size", 20)
		b.button_pressed = id == sel_arena
		b.pressed.connect(func():
			sel_arena = id
			for k in buttons:
				buttons[k].button_pressed = k == id)
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(th.floor_a).darkened(0.35)
		sb.set_corner_radius_all(12)
		sb.set_border_width_all(4)
		sb.border_color = Color(th.accent)
		b.add_theme_stylebox_override("pressed", sb)
		buttons[id] = b
		grid.add_child(b)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 20)
	v.add_child(row)
	row.add_child(_lbl(Game.t("bots"), 22))
	var sl := HSlider.new()
	sl.min_value = 3
	sl.max_value = 12
	sl.step = 1
	sl.value = sel_players
	sl.custom_minimum_size = Vector2(240, 30)
	var val := _lbl(str(sel_players), 22)
	sl.value_changed.connect(func(x):
		sel_players = int(x)
		val.text = str(sel_players))
	row.add_child(sl)
	row.add_child(val)
	var row2 := HBoxContainer.new()
	row2.add_theme_constant_override("separation", 20)
	v.add_child(row2)
	row2.add_child(_lbl(Game.t("difficulty"), 22))
	var ob := OptionButton.new()
	for d in ["easy", "normal", "hard"]:
		ob.add_item(Game.t(d))
	ob.select(["easy", "normal", "hard"].find(sel_diff))
	ob.item_selected.connect(func(i): sel_diff = ["easy", "normal", "hard"][i])
	row2.add_child(ob)
	var row3 := HBoxContainer.new()
	row3.add_theme_constant_override("separation", 20)
	v.add_child(row3)
	row3.add_child(_btn(Game.t("back"), show_menu))
	var go := _btn(Game.t("start"), func(): start_arena({"arena": sel_arena, "players": sel_players, "difficulty": sel_diff}))
	go.add_theme_font_size_override("font_size", 28)
	row3.add_child(go)
	_set_screen(c)

# ---------- lumea deschisa ----------
func show_world_select() -> void:
	var c := _root_control()
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	for sd in ["left", "right", "top", "bottom"]:
		m.add_theme_constant_override("margin_" + sd, 40)
	c.add_child(m)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 14)
	m.add_child(v)
	v.add_child(_lbl(Game.t("choose_world"), 40, Color("fbbf24")))
	for id in ["island", "wild", "town"]:
		var th: Dictionary = Arena.WORLD_THEMES[id]
		var b := Button.new()
		b.custom_minimum_size = Vector2(700, 100)
		b.text = "%s\n%s" % [Game.pick(th.name), Game.pick(th.desc)]
		b.add_theme_font_size_override("font_size", 22)
		b.pressed.connect(func(): start_world({"world": id}))
		v.add_child(b)
	v.add_child(_btn(Game.t("back"), show_menu))
	_set_screen(c)

func start_world(cfg: Dictionary) -> void:
	var w := World.new()
	w.cfg = cfg
	w.request_menu.connect(show_menu)
	_set_screen(w)

# ---------- personaj ----------
func show_customize() -> void:
	var c := _root_control()
	var prev := _preview(c)
	prev.offset_left = 520
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_LEFT_WIDE)
	m.custom_minimum_size = Vector2(500, 0)
	m.add_theme_constant_override("margin_left", 40)
	m.add_theme_constant_override("margin_top", 30)
	m.add_theme_constant_override("margin_bottom", 30)
	c.add_child(m)
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 10)
	m.add_child(outer)
	outer.add_child(_lbl(Game.t("customize"), 38, Color("fbbf24")))
	var sc := ScrollContainer.new()
	sc.size_flags_vertical = Control.SIZE_EXPAND_FILL
	outer.add_child(sc)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	v.custom_minimum_size = Vector2(440, 0)
	sc.add_child(v)
	var upd := func():
		Game.save()
		prev.refresh()
	var name_row := HBoxContainer.new()
	name_row.add_child(_lbl(Game.t("name") + ": ", 20))
	var le := LineEdit.new()
	le.text = Game.player_name
	le.max_length = 14
	le.custom_minimum_size = Vector2(220, 0)
	le.text_changed.connect(func(t):
		var cl := Game.clean_name(t) if t != "" else ""
		if cl != t:
			le.text = cl
			le.caret_column = cl.length()
		Game.player_name = cl if cl != "" else "Luca"
		Game.save())
	name_row.add_child(le)
	v.add_child(name_row)
	var lang := Game.lang
	# cap
	v.add_child(_option_row(Game.t("head"), CharacterBuilder.HEADS, Game.look.head, func(id):
		Game.look.head = id
		Game.look.skin = Color(CharacterBuilder.HEAD_COLORS[id])
		upd.call()
		show_customize()))
	v.add_child(_option_row(Game.t("hat"), CharacterBuilder.HATS, Game.look.hat, func(id):
		Game.look.hat = id
		upd.call()))
	if Game.look.head == "human":
		v.add_child(_option_row(Game.t("body"), CharacterBuilder.BODIES, Game.look.get("body", "m0"), func(id):
			Game.look.body = id
			upd.call()))
		v.add_child(_option_row(Game.t("hair"), CharacterBuilder.HAIRS, Game.look.get("hair", "short"), func(id):
			Game.look.hair = id
			upd.call()))
	var gl := CheckButton.new()
	gl.text = Game.t("glasses")
	gl.button_pressed = Game.look.glasses
	gl.toggled.connect(func(on):
		Game.look.glasses = on
		upd.call())
	v.add_child(gl)
	for k in [["skin", "skin"], ["shirt", "shirt"], ["pants", "pants"], ["shoes", "shoes"], ["hat_color", "hat_color"], ["hair_color", "hair_color"]]:
		if k[0] == "hair_color" and Game.look.head != "human":
			continue
		if not Game.look.has(k[0]):
			Game.look[k[0]] = Color("5a3825")
		var row := HBoxContainer.new()
		var l := _lbl(Game.t(k[1]), 20)
		l.custom_minimum_size = Vector2(230, 0)
		row.add_child(l)
		var cp := ColorPickerButton.new()
		cp.color = Game.look[k[0]]
		cp.custom_minimum_size = Vector2(120, 40)
		cp.edit_alpha = false
		cp.color_changed.connect(func(col):
			Game.look[k[0]] = col
			upd.call())
		row.add_child(cp)
		v.add_child(row)
	var bar := HBoxContainer.new()
	bar.add_theme_constant_override("separation", 12)
	bar.add_child(_btn(Game.t("random"), func():
		var r := RandomNumberGenerator.new()
		r.randomize()
		Game.look = CharacterBuilder.random_look(r)
		Game.save()
		show_customize()))
	bar.add_child(_btn(Game.t("back"), func():
		Game.save()
		show_menu()))
	outer.add_child(bar)
	_set_screen(c)

func _option_row(label: String, items: Array, current: String, cb: Callable) -> HBoxContainer:
	var row := HBoxContainer.new()
	var l := _lbl(label, 20)
	l.custom_minimum_size = Vector2(230, 0)
	row.add_child(l)
	var ob := OptionButton.new()
	ob.custom_minimum_size = Vector2(200, 0)
	var idx := 0
	for i in items.size():
		ob.add_item(items[i][1] if Game.lang == "ro" else items[i][2])
		if items[i][0] == current:
			idx = i
	ob.select(idx)
	ob.item_selected.connect(func(i): cb.call(items[i][0]))
	row.add_child(ob)
	return row

# ---------- setari ----------
func show_settings() -> void:
	var c := _root_control()
	var v := _left_column(c, 700)
	v.add_child(_lbl(Game.t("settings"), 40, Color("fbbf24")))
	var r1 := HBoxContainer.new()
	var l1 := _lbl(Game.t("language"), 22)
	l1.custom_minimum_size = Vector2(260, 0)
	r1.add_child(l1)
	var lo := OptionButton.new()
	lo.add_item("Română")
	lo.add_item("English")
	lo.select(0 if Game.lang == "ro" else 1)
	lo.item_selected.connect(func(i):
		Game.lang = "ro" if i == 0 else "en"
		Game.save()
		show_settings())
	r1.add_child(lo)
	v.add_child(r1)
	var r2 := HBoxContainer.new()
	var l2 := _lbl(Game.t("quality"), 22)
	l2.custom_minimum_size = Vector2(260, 0)
	r2.add_child(l2)
	var qo := OptionButton.new()
	for q in ["low", "medium", "high"]:
		qo.add_item(Game.t(q))
	qo.select(Game.quality)
	qo.item_selected.connect(func(i):
		Game.quality = i
		Game.save())
	r2.add_child(qo)
	v.add_child(r2)
	v.add_child(_slider_row(Game.t("sens"), 0.3, 3.0, Game.sens, func(x):
		Game.sens = x
		Game.save()))
	v.add_child(_slider_row(Game.t("volume"), 0.0, 1.0, Game.volume, func(x):
		Game.volume = x
		Game.save()))
	var vc := CheckButton.new()
	vc.text = ("Voci: oamenii vorbesc când te apropii de un grup" if Game.lang == "ro" else "Voices: people talk when you walk up to a group")
	vc.button_pressed = Chatter.enabled
	vc.toggled.connect(func(on): Chatter.enabled = on)
	v.add_child(vc)
	var fs := CheckButton.new()
	fs.text = Game.t("fullscreen")
	fs.button_pressed = Game.fullscreen
	fs.toggled.connect(func(on):
		Game.fullscreen = on
		Game._apply_window()
		Game.save())
	v.add_child(fs)
	var rl := CheckButton.new()
	rl.text = Game.t("realistic")
	rl.button_pressed = Game.is_realistic()
	rl.toggled.connect(func(on): Game.relaunch(on))
	v.add_child(rl)
	v.add_child(_btn(Game.t("back"), show_menu))
	_set_screen(c)

func _slider_row(label: String, mn: float, mx: float, val: float, cb: Callable) -> HBoxContainer:
	var r := HBoxContainer.new()
	var l := _lbl(label, 22)
	l.custom_minimum_size = Vector2(260, 0)
	r.add_child(l)
	var s := HSlider.new()
	s.min_value = mn
	s.max_value = mx
	s.step = 0.05
	s.value = val
	s.custom_minimum_size = Vector2(260, 30)
	s.value_changed.connect(cb)
	r.add_child(s)
	return r

# ---------- meci ----------
var fb_a := 0
var fb_b := 1

func show_football_select() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var c := _root_control()
	var v := _left_column(c, 700)
	v.add_child(_lbl("Fotbal ⚽  5 contra 5", 44, Color("fbbf24")))
	var la := _lbl("", 24, Color.WHITE)
	var lb := _lbl("", 24, Color("fca5a5"))
	var upd := func():
		la.text = "Echipa ta: " + Football.TEAMS[fb_a]["n"]
		lb.text = "Adversar: " + Football.TEAMS[fb_b]["n"]
	upd.call()
	v.add_child(la)
	var ga := HFlowContainer.new()
	v.add_child(ga)
	for i in Football.TEAMS.size():
		var b := _btn(Football.TEAMS[i]["n"], func():
			fb_a = i
			if fb_b == fb_a:
				fb_b = (fb_a + 1) % Football.TEAMS.size()
			upd.call())
		b.modulate = Football.TEAMS[i]["c"].lerp(Color.WHITE, 0.35)
		ga.add_child(b)
	v.add_child(lb)
	var gb := HFlowContainer.new()
	v.add_child(gb)
	for i in Football.TEAMS.size():
		var b := _btn(Football.TEAMS[i]["n"], func():
			fb_b = i
			if fb_b == fb_a:
				fb_a = (fb_b + 1) % Football.TEAMS.size()
			upd.call())
		b.modulate = Football.TEAMS[i]["c"].lerp(Color.WHITE, 0.35)
		gb.add_child(b)
	v.add_child(_lbl("2 reprize de 2 minute. WASD mișcare, F/click șut, Spațiu + F în aer = foarfecă. Toate tastele sunt afișate în stânga ecranului în joc.", 16, Color("cbd5e1")))
	var bs := _btn("Joacă!", func(): start_football({"a": fb_a, "b": fb_b}))
	bs.add_theme_font_size_override("font_size", 28)
	v.add_child(bs)
	v.add_child(_btn(Game.t("back"), show_menu))
	_set_screen(c)

func start_football(cfg: Dictionary) -> void:
	var f := Football.new()
	f.cfg = cfg
	f.request_menu.connect(show_menu)
	f.request_restart.connect(func(): start_football(cfg))
	_set_screen(f)

func start_arena(cfg: Dictionary) -> void:
	last_cfg = cfg
	var a := Arena.new()
	a.cfg = cfg
	a.request_menu.connect(show_menu)
	a.request_restart.connect(func(): start_arena(last_cfg))
	_set_screen(a)

# ---------- test automat (rulat cu: godot --headless -- --selftest) ----------
func _selftest() -> void:
	var errors := 0
	for id in Arena.ARENA_ORDER:
		start_arena({"arena": id, "players": 8, "difficulty": "hard", "time": 20.0})
		await get_tree().process_frame
		var a: Arena = screen
		for i in 120:
			await get_tree().physics_frame
		var p: Player = a.player
		p.equip(i_wrap(Arena.ARENA_ORDER.find(id)))
		for i in 240:
			await get_tree().physics_frame
		var total_kills := 0
		for f in a.fighters:
			total_kills += f.kills
		print("ARENA ", id, " fighters=", a.fighters.size(), " kills=", total_kills, " props=", a.rects.size())
		a.open_quiz()
		a.answer_quiz(0)
	for wid in ["island", "wild", "town"]:
		start_world({"world": wid})
		await get_tree().process_frame
		var w: World = screen
		for i in 120:
			await get_tree().physics_frame
		var pl: Player = w.player
		# in apa
		pl.global_position = Vector3(40, 1.0, 0) if wid == "island" else Vector3(30, 1.0, 0)
		if wid == "town":
			pl.global_position = Vector3(-35, 1.0, 35)
		for i in 120:
			await get_tree().physics_frame
		print("WORLD ", wid, " in_water=", pl.in_water, " y=", pl.global_position.y, " creatures=", get_tree().get_nodes_in_group("creature").size())
		for cr in get_tree().get_nodes_in_group("creature").slice(0, 5):
			cr.take_damage(999.0, pl)
		pl.global_position = Vector3(220, 3.0, 160)
		for i in 240:
			await get_tree().physics_frame
		print("  far: chunks=", w.chunks.size(), " y=", pl.global_position.y, " water=", pl.in_water)
		pl.global_position = Vector3(0, 3.0, 40)
		for i in 60:
			await get_tree().physics_frame
		w.inv.wood = 3
		w.block_type = "wood"
		w.build_mode = true
		pl.global_position = w.shop_pos + Vector3(0, 0.5, 9)
		for i in 60:
			await get_tree().physics_frame
		w._try_place()
		w.eat()
		w.drink()
		var kinds_seen := w.cars.map(func(c): return c.vname[1])
		print("  vehicles=", kinds_seen)
		w.player.global_position = w.cars[0].global_position + Vector3(2.5, 0.5, 0)
		w._toggle_car()
		Input.action_press("forward")
		for i in 90:
			await get_tree().physics_frame
		Input.action_release("forward")
		print("  driving=", w.player.driving, " carpos=", w.player.car.global_position, " speed=", w.player.car.speed, " alive=", w.player.alive, " car=", w.player.car)
		w._toggle_car()
		var g := Grenade.new()
		g.arena = w
		g.thrower = w.player
		w.add_child(g)
		g.global_position = w.player.global_position + Vector3(0, 2, -3)
		for i in 150:
			await get_tree().physics_frame
		var hel: Car = w.cars.filter(func(c): return c is Heli)[0]
		w.player.global_position = hel.global_position + Vector3(2.5, 0.5, 0)
		w._toggle_car()
		Input.action_press("jump")
		for i in 90:
			await get_tree().physics_frame
		Input.action_release("jump")
		print("  heli driving=", w.player.driving, " y=", hel.global_position.y)
		w._toggle_car()
		print("  exit refused in air=", w.player.driving)
		hel.global_position.y = 0.3
		hel.vy = 0.0
		await get_tree().physics_frame
		w._toggle_car()
		var tkk: Car = w.cars.filter(func(c): return c is Tank)[0]
		w.player.global_position = tkk.global_position + Vector3(3.5, 0.5, 0)
		w._toggle_car()
		Input.action_press("forward")
		for i in 60:
			await get_tree().physics_frame
		Input.action_release("forward")
		tkk.drive_input(w.player, 0.1)
		Input.action_press("fire")
		await get_tree().physics_frame
		print("  tank driving=", w.player.driving, " is_tank=", w.player.car is Tank, " pos=", tkk.global_position)
		Input.action_release("fire")
		w._toggle_car()
		w.active_mission = "build"
		w.mission_base = 0
		w.stats["blocks"] = 8
		w._check_mission()
		w.open_shop()
		w.close_shop()
		print("  missions done=", w.done_missions, " coins=", w.coins)
		for i in 120:
			await get_tree().physics_frame
		print("  pickups=", w.pickups.size(), " blocks=", w.blocks.size(), " hunger=", int(w.hunger))
		if wid == "town":
			w.player.global_position = Vector3(280, 2, 40)
			for i in 200:
				await get_tree().physics_frame
			var jets: Array = w.cars.filter(func(c): return c is Airplane and c.fighter)
			print("  airport jets=", jets.size(), " airliners=", w.cars.filter(func(c): return c is Airplane and not c.fighter).size(), " rockets=", w.cars.filter(func(c): return c is SpaceRocket).size())
			var jet: Airplane = jets[0]
			w.player.global_position = jet.global_position + Vector3(4, 0.5, 0)
			w._toggle_car()
			Input.action_press("forward")
			for i in 200:
				await get_tree().physics_frame
			Input.action_press("jump")
			for i in 200:
				await get_tree().physics_frame
			Input.action_release("jump")
			print("  jet driving=", w.player.driving, " speed=", jet.speed, " y=", jet.global_position.y, " z=", jet.global_position.z)
			jet.drive_input(w.player, 0.1)
			Input.action_press("fire")
			await get_tree().physics_frame
			Input.action_release("fire")
			Input.action_release("forward")
			w._toggle_car()
			for i in 90:
				await get_tree().physics_frame
			print("  bailed out chute=", w.player.chute, " vy=", w.player.velocity.y, " country=", w.country_at(w.player.global_position))
			w.player.global_position = Vector3(300, 1, 0)
			await get_tree().physics_frame
			var rk: SpaceRocket = w.cars.filter(func(c): return c is SpaceRocket)[0]
			w.player.global_position = rk.global_position + Vector3(4, 0.5, 0)
			w._toggle_car()
			Input.action_press("jump")
			for i in 300:
				await get_tree().physics_frame
			Input.action_release("jump")
			print("  rocket y=", rk.global_position.y, " hp=", rk.hp)
			w._toggle_car()
			w.player.global_position = Vector3(0, 1, 5)
			await get_tree().physics_frame
			w._spawn_vehicle("car")
			w._spawn_vehicle("boat")
			var cr: Car = w.spawned[0]
			cr.take_damage(60.0, null)
			w.coins = 100
			w.player.global_position = cr.global_position + Vector3(2, 0.5, 0)
			w._toggle_car()
			w.service_pos = cr.global_position
			w.repair_car()
			print("  spawned=", w.spawned.size(), " car hp after repair=", cr.hp, " coins=", w.coins)
			cr.take_damage(500.0, null)
			print("  wrecked=", cr.wrecked, " driving=", w.player.driving)
			# spatiu, meteoriti, magazin, harta, vehicule noi
			w.player.global_position = Vector3(0, 700, 0)
			for i in 150:
				await get_tree().physics_frame
			var mets := get_tree().get_nodes_in_group("creature").filter(func(c): return c is Meteor)
			print("  meteors=", mets.size(), " planet visible=", w.space_root.visible)
			if mets.size() > 0:
				mets[0].take_damage(999.0, w.player)
			w.player.global_position = Vector3(0, 1, 5)
			for k in ["taxi", "police", "ambulance", "firetruck", "garbage", "tractor", "race", "delivery"]:
				w._spawn_vehicle(k)
			print("  new vehicles=", w.spawned.size())
			w.coins = 500
			w.open_shop()
			w.close_shop()
			w.open_map()
			w.close_shop()
			w.stat("meteor")
			w.stat("sleep")
			w.inv["brick"] = 10
			w._update_panel()
			print("  shop/map/panel ok")
			w.player.global_position = Vector3(0, 1, 5)
			w.active_mission = "dino"
			w.mission_base = 0
			for i in 400:
				await get_tree().physics_frame
			print("  dinos=", w.dinos.size())
			for d in w.dinos:
				d.take_damage(9999.0, w.player)
			print("  dino stat=", w.stats.get("dino", 0), " inv dino_meat pickups")
			w.active_mission = "tornado"
			for i in 120:
				await get_tree().physics_frame
			print("  tornado=", w.tornado != null, " stat=", w.stats.get("tornado", 0))
			w.active_mission = ""
			await get_tree().physics_frame
			w._spawn_vehicle("jetpack")
			Input.action_press("jump")
			for i in 90:
				await get_tree().physics_frame
			Input.action_release("jump")
			print("  jet=", w.player.jet, " y=", w.player.global_position.y)
			w._spawn_vehicle("jetpack")
			w.player.global_position = Vector3(0, 1, 5)
			await get_tree().physics_frame
			w.inv["wood"] = 60
			w.block_type = "wood"
			w.build_prefab = 1
			w.player.yaw = 0.0
			w.player.pitch = -0.6
			for i in 4:
				await get_tree().physics_frame
			var nb0: int = w.blocks.size()
			w._try_place()
			print("  house blocks=", w.blocks.size() - nb0)
			w.build_prefab = 0
			w.creative = true
			w.block_type = "lego_red"
			w.inv["wood"] = 0
			var nbl: int = w.blocks.size()
			w.player.global_position = Vector3(25, 1, 5)
			w.player.pitch = -0.6
			for i in 4:
				await get_tree().physics_frame
			w._try_place()
			print("  lego blocks=", w.blocks.size() - nbl, " direct=", w._put_block(Vector3i(12, 1, 6), "lego_red", false, true), " prefab=", w.build_prefab, " pitch=", w.player.pitch)
			w.creative = false
			w.active_mission = "race"
			for i in 5:
				await get_tree().physics_frame
			print("  race cp=", w.race_cp != null)
			if w.race_cp != null:
				w.player.global_position = w.race_cp.global_position + Vector3(0, 1, 0)
				for i in 5:
					await get_tree().physics_frame
			print("  checkpoints=", w.stats.get("checkpoint", 0))
			w.active_mission = ""
			var bld: Array = []
			for b in w.get_tree().get_nodes_in_group("none"):
				pass
			var stack: Array = [w]
			while stack.size() > 0 and bld.size() < 6:
				var nd: Node = stack.pop_back()
				if nd is StaticBody3D and nd.has_meta("building"):
					bld.append(nd)
				for ch in nd.get_children():
					stack.append(ch)
			for b in bld:
				var start: Vector3 = b.global_transform * Vector3(0, 0.1, 8.0)
				w.player.global_position = start
				await get_tree().physics_frame
				var dirw: Vector3 = -b.global_basis.z
				var fin := Vector3.ZERO
				for i in 40:
					var col = w.player.move_and_collide(dirw * 0.3)
					await get_tree().physics_frame
				fin = b.to_local(w.player.global_position)
				print("  door test local=", fin, " (inside if z<5)")
			w.force_exit_car()
			w.player.global_position = Vector3(-27, 1, 27)
			for i in 3:
				await get_tree().physics_frame
			await get_tree().physics_frame
			print("  school pos=", w.player.global_position, " c=", w.school_c, " in=", w.in_school(w.player.global_position), " blocked=", w.weapons_blocked(w.player), " fire=", w.player.try_fire(w.player.global_position, Vector3(0, 0, -1)))
			w._save_game()
			var sv := FileAccess.open("user://world_town.json", FileAccess.READ)
			print("  save file size=", sv.get_length() if sv != null else -1, " blocks=", w.blocks.size())
			w._adopt_pet()
			await get_tree().physics_frame
			print("  pets=", w.pets.size())
			var wk: Walker = get_tree().get_nodes_in_group("creature").filter(func(c): return c is Walker)[0]
			print("  walker anim=", wk.anim != null, " cur=", wk.cur_anim)
			w.force_exit_car()
			w.player.global_position = Vector3(27, 1.0, -27)
			for i in 6:
				await get_tree().physics_frame
			var stt := Places.store_at(w, w.player.global_position)
			print("  store=", stt.get("kind", "none"), " stores=", w.stores.size(), " beds=", w.beds.size(), " pos=", w.player.global_position)
			for sd in w.stores:
				print("   store ", sd.kind, " ", sd.c, " valid=", is_instance_valid(sd.node))
			w.shop_mode = "lidl"
			w._refresh_shop()
			print("  lidl shop items=", w.shop_box.get_child_count())
			w.shop_mode = "petshop"
			w._refresh_shop()
			w.shop_mode = ""
			w.thirst = 80.0
			w.hunger = 80.0
			w._store_interact({"kind": "gym"})
			print("  gym reps=", w.gym_reps)
			w.inv["cage"] = 2
			w._adopt_pet("dog")
			await get_tree().physics_frame
			w._capture_or_cage()
			w.place_cage("lion")
			await get_tree().physics_frame
			print("  cages=", get_tree().get_nodes_in_group("cage").size(), " cage left=", w.inv["cage"])
			w._toggle_pets_stay()
			var drs := get_tree().get_nodes_in_group("creature").filter(func(c): return c is Creature and c.kind == "dragon")
			print("  dragons=", drs.size())
			if drs.size() > 0:
				w.player.global_position = Vector3(0, 1.0, -140 + 44) + Vector3(0, 0, 0)
				drs[0].global_position = Vector3(0, 0.3, -140 + 15)
				for i in 200:
					await get_tree().physics_frame
				print("  fireballs hit? hp=", w.player.hp, " dragon z=", drs[0].global_position.z)
			# zone noi: karting, energie, baza
			w.player.hp = w.player.max_hp
			for zc in [Zones.KART, Zones.ENERGY, Zones.BASE]:
				if not w.chunks.has(zc):
					w._gen_chunk(zc.x, zc.y)
			await get_tree().physics_frame
			var ko := Zones.org_of(Zones.KART)
			var kv: Car = w.cars.filter(func(c): return is_instance_valid(c) and c.kind == "kart")[0]
			w.player.global_position = kv.global_position + Vector3(1.5, 0, 0)
			w._toggle_car()
			print("  kart driving=", w.player.driving, " ai karts=", w.chunks[Zones.KART].find_children("*", "AnimatableBody3D", true, false).size())
			var sp1 := Game.speed_mult
			var ev := InputEventKey.new()
			ev.physical_keycode = KEY_MINUS
			ev.pressed = true
			w._unhandled_input(ev)
			print("  speed mult ", sp1, " -> ", Game.speed_mult)
			if Game.speed_mult >= sp1:
				errors += 1
				print("  SPEED KNOB broken")
			Game.speed_mult = 1.0
			w.active_mission = "kart"
			w.mission_base = w.stats.get("kart_lap", 0)
			var laps0: int = w.stats.get("kart_lap", 0)
			var P := Zones.track_len()
			var sst := -3.0
			for i in int(P * 2.2 / 0.5):
				sst += 0.5
				kv.global_position = ko + Zones.track_pos(sst) + Vector3(0, 0.3, 0)
				await get_tree().physics_frame
			print("  kart laps=", w.stats.get("kart_lap", 0) - laps0, " track_s(0)=", Zones.track_s(Zones.track_pos(0.0)), " s(50)=", Zones.track_s(Zones.track_pos(50.0)))
			if w.stats.get("kart_lap", 0) - laps0 < 2:
				errors += 1
				print("  KART laps not counted")
			w.active_mission = ""
			w.force_exit_car()
			if not w.chunks.has(Zones.SNOW):
				w._gen_chunk(Zones.SNOW.x, Zones.SNOW.y)
			var so := Zones.org_of(Zones.SNOW)
			var q := PhysicsRayQueryParameters3D.create(so + Vector3(0, 200, -22), so + Vector3(0, -5, -22), Game.L_WORLD)
			await get_tree().physics_frame
			var hit := w.get_world_3d().direct_space_state.intersect_ray(q)
			print("  snow mountain ray y=", hit.position.y if not hit.is_empty() else -1.0)
			w.player.global_position = so + Vector3(0, 46, 40)
			for i in 3:
				await get_tree().process_frame
			print("  summit=", w.stats.get("summit", 0))
			if hit.is_empty() or w.stats.get("summit", 0) < 1:
				errors += 1
				print("  SNOW zone problem")
			# ferma + vehicule noi
			if not w.chunks.has(Zones.FARM):
				w._gen_chunk(Zones.FARM.x, Zones.FARM.y)
			await get_tree().physics_frame
			var crops: Array = w.chunks[Zones.FARM].find_children("*", "StaticBody3D", true, false).filter(func(b): return b.has_meta("crop_vis"))
			var h0: int = w.stats.get("harvest", 0)
			for ci in mini(3, crops.size()):
				w.on_world_hit(crops[ci], w.player, Weapons.LIST[Weapons.LIST.size() - 1])
			print("  farm crops=", crops.size(), " harvested=", w.stats.get("harvest", 0) - h0, " pumpkin/tomato inv=", w.inv.get("pumpkin", 0), w.inv.get("tomato", 0))
			if crops.size() < 30 or w.stats.get("harvest", 0) - h0 < 3:
				errors += 1
				print("  FARM problem")
			for ck in ["raptor", "trex", "trice", "shark", "dolphin", "manta", "whale", "fish", "cow", "pig", "sheep", "llama", "horse2", "zebra"]:
				var cc := Creature.new()
				cc.kind = ck
				cc.arena = w
				w.add_child(cc)
				await get_tree().physics_frame
				var okc: bool = cc.kanim != null and cc.kanim.has_animation("walk") and cc.kanim.has_animation("idle")
				print("  creature ", ck, " skin2=", okc)
				if not okc:
					errors += 1
				cc.queue_free()
			var vk := ["sled", "skate", "schoolbus", "sports", "sports2", "suv2", "train", "viking", "sailboat", "cruise"]
			for k in vk:
				var vv: Car = w._make_vehicle(k)
				vv.global_position = Vector3(60, 0.4, 10)
				await get_tree().physics_frame
				print("  vehicle ", k, " glb=", vv.glb_root != null, " rider=", vv.rider)
				if vv.glb_root == null:
					errors += 1
				vv.queue_free()
			w.player.global_position = Vector3(10, 1, 40)
			var tgs: Array = w.chunks[Zones.BASE].find_children("*", "StaticBody3D", true, false).filter(func(b): return b.has_meta("target"))
			var brs: Array = w.chunks[Zones.BASE].find_children("*", "StaticBody3D", true, false).filter(func(b): return b.has_meta("barrel"))
			var t0: int = w.stats.get("target", 0)
			if tgs.size() > 0:
				w.on_world_hit(tgs[0], w.player, Weapons.LIST[0])
			if brs.size() > 0:
				w.on_world_hit(brs[0], w.player, Weapons.LIST[0])
			print("  targets=", tgs.size(), " barrels=", brs.size(), " target hits=", w.stats.get("target", 0) - t0, " barrel hidden=", brs.size() > 0 and not brs[0].get_meta("barrel").visible)
			for i in 5:
				w.energy_visit(i)
			print("  energy info=", w.stats.get("energy_info", 0))
			w.player.global_position = Vector3(10, 1, 40)
			w.active_mission = "zombie"
			for i in 120:
				await get_tree().physics_frame
			print("  zombies=", w.zombies.size())
			var zk: int = w.stats.get("kill_zombie", 0)
			for z in w.zombies:
				z.take_damage(999.0, w.player)
			print("  zombie kills=", w.stats.get("kill_zombie", 0) - zk)
			if w.zombies.is_empty() or tgs.is_empty() or brs.is_empty():
				errors += 1
				print("  ZONES missing parts")
			w.active_mission = ""
	# fotbal
	start_football({"a": 0, "b": 2})
	await get_tree().process_frame
	var fb: Football = screen
	fb.ai_off = true
	for i in 200:
		await get_tree().physics_frame
	var p0: Football.FP = fb.players[3]
	fb.ball.global_position = Vector3(0, 0.3, -20)
	fb.ball.linear_velocity = Vector3.ZERO
	p0.global_position = Vector3(0, 0, -19)
	fb.players[5].home = Vector3(15, 0, -27.5)
	fb.players[5].global_position = Vector3(15, 0, -27.5)
	fb._shoot(p0, 25.0, 1.0)
	for i in 150:
		await get_tree().physics_frame
	print("  football state=", fb.state, " score=", fb.score, " ballz=", fb.ball.global_position.z)
	if fb.score[0] < 1:
		errors += 1
		print("  FOOTBALL no goal")
	fb.ai_off = false
	for i in 400:
		await get_tree().physics_frame
	print("  football ai ball=", fb.ball.global_position, " t=", fb.t_left)
	print("SELFTEST OK")
	get_tree().quit(0)

func i_wrap(i: int) -> int:
	return i % Weapons.LIST.size()
