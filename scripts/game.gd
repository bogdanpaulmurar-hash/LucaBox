extends Node
# Autoload "Game": setari, limba, personaj, sunete, verificare update.

signal update_found
signal update_checked(state: String)
signal update_progress(msg: String)
signal update_pct(frac: float)

const REPO := "bogdanpaulmurar-hash/LucaBox"
const SAVE_PATH := "user://lucabox.cfg"
var speed_mult := 1.0  # reglaj viteza vehicule (- / +), salvat
const L_WORLD := 1
const L_BODY := 2

var version: String = ProjectSettings.get_setting("application/config/version", "0.0.0")
var lang := "ro"
var player_name := "Luca"
var look := {}
var quality := 1
var sens := 1.0
var fullscreen := false
var volume := 0.7
var update_info := {}
var theme_res: Theme
var _sfx := {}

func _ready() -> void:
	look = CharacterBuilder.default_look()
	_load()
	_setup_input()
	_make_theme()
	_apply_window()
	if not DisplayServer.get_name() == "headless":
		check_update()

func t(key: String) -> String:
	var e = Strings.T.get(key)
	if e == null:
		return key
	return e[0] if lang == "ro" else e[1]

func pick(pair: Array) -> String:
	return pair[0] if lang == "ro" else pair[1]

func _setup_input() -> void:
	var map := {
		"forward": KEY_W, "back": KEY_S, "left": KEY_A, "right": KEY_D,
		"jump": KEY_SPACE, "sprint": KEY_SHIFT, "reload": KEY_R,
		"next_weapon": KEY_E, "prev_weapon": KEY_Q, "view": KEY_V, "knife": KEY_F, "eat": KEY_C, "drink": KEY_X, "build": KEY_B, "interact": KEY_T, "dive": KEY_CTRL, "grenade": KEY_G, "vehicle": KEY_Y, "chute": KEY_P, "spawnmenu": KEY_N, "map": KEY_M,
	}
	for a in map:
		if not InputMap.has_action(a):
			InputMap.add_action(a)
			var ev := InputEventKey.new()
			ev.physical_keycode = map[a]
			InputMap.action_add_event(a, ev)
	var arrows := {"forward": KEY_UP, "back": KEY_DOWN, "left": KEY_LEFT, "right": KEY_RIGHT}
	for a in arrows:
		var ev2 := InputEventKey.new()
		ev2.physical_keycode = arrows[a]
		InputMap.action_add_event(a, ev2)
	for a in ["fire", "aim"]:
		if not InputMap.has_action(a):
			InputMap.add_action(a)
			var m := InputEventMouseButton.new()
			m.button_index = MOUSE_BUTTON_LEFT if a == "fire" else MOUSE_BUTTON_RIGHT
			InputMap.action_add_event(a, m)

func _apply_window() -> void:
	if DisplayServer.get_name() == "headless":
		return
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED)

func is_realistic() -> bool:
	return RenderingServer.get_current_rendering_method() != "gl_compatibility"

func relaunch(realistic: bool) -> void:
	save()
	var args := ["--rendering-method", "forward_plus" if realistic else "gl_compatibility"]
	OS.create_process(OS.get_executable_path(), args)
	get_tree().quit()

func apply_quality(vp: Viewport) -> void:
	match quality:
		0:
			vp.msaa_3d = Viewport.MSAA_DISABLED
			vp.scaling_3d_scale = 0.75
		1:
			vp.msaa_3d = Viewport.MSAA_2X
			vp.scaling_3d_scale = 1.0
		_:
			vp.msaa_3d = Viewport.MSAA_4X
			vp.scaling_3d_scale = 1.0

func save() -> void:
	var c := ConfigFile.new()
	c.set_value("p", "lang", lang)
	c.set_value("p", "name", player_name)
	c.set_value("p", "look", look)
	c.set_value("p", "quality", quality)
	c.set_value("p", "sens", sens)
	c.set_value("p", "fullscreen", fullscreen)
	c.set_value("p", "volume", volume)
	c.set_value("p", "speed_mult", speed_mult)
	c.save(SAVE_PATH)

func _load() -> void:
	var c := ConfigFile.new()
	if c.load(SAVE_PATH) != OK:
		return
	lang = c.get_value("p", "lang", lang)
	player_name = c.get_value("p", "name", player_name)
	var l = c.get_value("p", "look", {})
	if l is Dictionary:
		for k in l:
			look[k] = l[k]
	quality = c.get_value("p", "quality", quality)
	speed_mult = clampf(float(c.get_value("p", "speed_mult", 1.0)), 0.2, 2.0)
	sens = c.get_value("p", "sens", sens)
	fullscreen = c.get_value("p", "fullscreen", fullscreen)
	volume = c.get_value("p", "volume", volume)

func clean_name(s: String) -> String:
	var out := ""
	for ch in s:
		if ch.to_upper() != ch.to_lower() or ch in "0123456789 _":
			out += ch
	out = out.strip_edges().left(14)
	return out if out != "" else "Luca"

# ---------- tema UI ----------
func _make_theme() -> void:
	theme_res = Theme.new()
	theme_res.default_font_size = 22
	for st in ["normal", "hover", "pressed", "focus"]:
		var sb := StyleBoxFlat.new()
		sb.set_corner_radius_all(12)
		sb.set_content_margin_all(10)
		sb.content_margin_left = 18
		sb.content_margin_right = 18
		match st:
			"normal": sb.bg_color = Color("334155")
			"hover": sb.bg_color = Color("475569")
			"pressed": sb.bg_color = Color("f59e0b")
			"focus":
				sb.bg_color = Color(0, 0, 0, 0)
				sb.set_border_width_all(2)
				sb.border_color = Color("f59e0b")
		theme_res.set_stylebox(st, "Button", sb)
		if st != "focus":
			theme_res.set_stylebox(st, "OptionButton", sb)
			theme_res.set_stylebox(st, "ColorPickerButton", sb)
	var pb := StyleBoxFlat.new()
	pb.bg_color = Color(0.06, 0.09, 0.16, 0.85)
	pb.set_corner_radius_all(14)
	pb.set_content_margin_all(16)
	theme_res.set_stylebox("panel", "PanelContainer", pb)
	theme_res.set_color("font_color", "Button", Color.WHITE)
	theme_res.set_color("font_pressed_color", "Button", Color("0f172a"))

# ---------- sunete procedurale ----------
func _wav(dur: float, fn: Callable) -> AudioStreamWAV:
	var rate := 22050
	var n := int(dur * rate)
	var bytes := PackedByteArray()
	bytes.resize(n * 2)
	for i in n:
		var tt := float(i) / rate
		var v: float = clampf(fn.call(tt), -1.0, 1.0)
		bytes.encode_s16(i * 2, int(v * 30000.0))
	var s := AudioStreamWAV.new()
	s.format = AudioStreamWAV.FORMAT_16_BITS
	s.mix_rate = rate
	s.stereo = false
	s.data = bytes
	return s

func get_sfx(kind: String) -> AudioStreamWAV:
	if _sfx.has(kind):
		return _sfx[kind]
	var s: AudioStreamWAV
	match kind:
		"pistol": s = _wav(0.14, func(x): return (randf() * 2.0 - 1.0) * exp(-x * 45.0) * 0.8 + sin(TAU * 190.0 * x) * exp(-x * 35.0) * 0.5)
		"rifle": s = _wav(0.14, func(x): return (randf() * 2.0 - 1.0) * exp(-x * 32.0) * 0.8 + sin(TAU * 140.0 * x) * exp(-x * 30.0) * 0.5)
		"heavy": s = _wav(0.4, func(x): return (randf() * 2.0 - 1.0) * exp(-x * 13.0) * 0.7 + sin(TAU * 70.0 * x) * exp(-x * 10.0) * 0.8)
		"laser": s = _wav(0.2, func(x): return sin(TAU * (1100.0 - 3200.0 * x) * x) * exp(-x * 10.0) * 0.7)
		"boom": s = _wav(0.9, func(x): return (randf() * 2.0 - 1.0) * exp(-x * 5.0) * 0.8 + sin(TAU * 55.0 * x) * exp(-x * 4.0))
		"hit": s = _wav(0.07, func(x): return sin(TAU * 1300.0 * x) * exp(-x * 50.0) * 0.6)
		"pickup": s = _wav(0.3, func(x): return sin(TAU * (500.0 + 1500.0 * x) * x) * sin(PI * x / 0.3) * 0.6)
		"good": s = _wav(0.35, func(x): return sin(TAU * (660.0 if x < 0.15 else 990.0) * x) * exp(-x * 5.0) * 0.6)
		"bad": s = _wav(0.35, func(x): return sin(TAU * (330.0 if x < 0.15 else 220.0) * x) * exp(-x * 5.0) * 0.6)
		_: s = _wav(0.1, func(x): return (randf() * 2.0 - 1.0) * exp(-x * 60.0) * 0.4)
	_sfx[kind] = s
	return s

func play_sfx(kind: String, parent: Node, pos: Vector3, vol_db := 0.0) -> void:
	if volume <= 0.01 or DisplayServer.get_name() == "headless":
		return
	var p := AudioStreamPlayer3D.new()
	p.stream = get_sfx(kind)
	p.volume_db = linear_to_db(volume) + vol_db
	p.max_distance = 70.0
	p.unit_size = 12.0
	parent.add_child(p)
	p.global_position = pos
	p.finished.connect(p.queue_free)
	p.play()

func play_ui(kind: String) -> void:
	if volume <= 0.01 or DisplayServer.get_name() == "headless":
		return
	var p := AudioStreamPlayer.new()
	p.stream = get_sfx(kind)
	p.volume_db = linear_to_db(volume)
	add_child(p)
	p.finished.connect(p.queue_free)
	p.play()

# ---------- update ----------
func _ver_parts(v: String) -> Array:
	var parts := v.trim_prefix("v").split(".")
	var out := []
	for p in parts:
		out.append(int(p))
	while out.size() < 3:
		out.append(0)
	return out

func is_newer(remote: String, local: String) -> bool:
	var a := _ver_parts(remote)
	var b := _ver_parts(local)
	for i in 3:
		if a[i] != b[i]:
			return a[i] > b[i]
	return false

func check_update() -> void:
	var req := HTTPRequest.new()
	req.timeout = 8.0
	add_child(req)
	req.request_completed.connect(func(result: int, code: int, _h: PackedStringArray, body: PackedByteArray):
		req.queue_free()
		if result != HTTPRequest.RESULT_SUCCESS or code != 200:
			update_checked.emit("fail")
			return
		var data = JSON.parse_string(body.get_string_from_utf8())
		if not (data is Dictionary) or not data.has("tag_name"):
			update_checked.emit("fail")
			return
		if not is_newer(str(data["tag_name"]), version):
			update_checked.emit("latest")
			return
		var exe_url := ""
		var exe_size := 0
		for a in data.get("assets", []):
			if str(a.get("name", "")).ends_with(".exe"):
				exe_url = str(a.get("browser_download_url", ""))
				exe_size = int(a.get("size", 0))
		update_info = {"tag": str(data["tag_name"]), "page": str(data.get("html_url", "")), "exe": exe_url, "size": exe_size}
		update_found.emit()
		update_checked.emit("new"))
	req.request("https://api.github.com/repos/%s/releases/latest" % REPO, ["User-Agent: LucaBox"])

func open_download_page() -> void:
	var url: String = update_info.get("page", "https://github.com/%s/releases/latest" % REPO)
	if url.begins_with("https://github.com/" + REPO + "/"):
		OS.shell_open(url)

var _updating := false

func self_update() -> void:
	var url: String = update_info.get("exe", "")
	var prefix := "https://github.com/" + REPO + "/releases/download/"
	if OS.get_name() != "Windows" or OS.has_feature("editor") or not url.begins_with(prefix):
		open_download_page()
		return
	if _updating:
		return
	_updating = true
	update_pct.emit(0.0)
	update_progress.emit(t("updating"))
	var dl := HTTPRequest.new()
	dl.use_threads = true
	dl.download_chunk_size = 65536
	dl.download_file = OS.get_user_data_dir() + "/LucaBox_new.exe"
	add_child(dl)
	var tm := Timer.new()
	tm.wait_time = 0.5
	add_child(tm)
	var last := [0, 0.0]
	tm.timeout.connect(func():
		if not is_instance_valid(dl):
			tm.queue_free()
			return
		var got := dl.get_downloaded_bytes()
		var tot := dl.get_body_size()
		if tot <= 0:
			tot = int(update_info.get("size", 0))
		if got != last[0]:
			last[0] = got
			last[1] = 0.0
		else:
			last[1] += 0.5
		if tot > 0:
			update_pct.emit(clampf(float(got) / float(tot), 0.0, 1.0))
			update_progress.emit("%s %d%%  (%d / %d MB)" % [t("updating"), int(100.0 * got / tot), got / 1048576, tot / 1048576])
		else:
			update_pct.emit(-1.0)
			update_progress.emit("%s %d MB" % [t("updating"), got / 1048576])
		if last[1] > 60.0:
			dl.cancel_request()
			dl.queue_free()
			tm.queue_free()
			_updating = false
			update_pct.emit(-2.0)
			update_progress.emit(t("update_failed")))
	tm.start()
	dl.request_completed.connect(func(result: int, code: int, _h: PackedStringArray, _b: PackedByteArray):
		dl.queue_free()
		tm.queue_free()
		_updating = false
		if result != HTTPRequest.RESULT_SUCCESS or code != 200:
			update_progress.emit(t("update_failed"))
			return
		var exe := OS.get_executable_path()
		var newf: String = OS.get_user_data_dir() + "/LucaBox_new.exe"
		var bat: String = OS.get_user_data_dir() + "/update.bat"
		var f := FileAccess.open(bat, FileAccess.WRITE)
		if f == null:
			update_progress.emit(t("update_failed"))
			return
		var w := func(p: String) -> String: return p.replace("/", "\\")
		f.store_string("@echo off\r\ntimeout /t 3 /nobreak >nul\r\n:retry\r\nmove /y \"%s\" \"%s\" >nul 2>&1\r\nif errorlevel 1 (timeout /t 2 /nobreak >nul & goto retry)\r\nstart \"\" \"%s\"\r\n" % [w.call(newf), w.call(exe), w.call(exe)])
		f.close()
		OS.create_process("cmd.exe", ["/c", w.call(bat)])
		get_tree().quit())
	if dl.request(url, ["User-Agent: LucaBox"]) != OK:
		update_progress.emit(t("update_failed"))
