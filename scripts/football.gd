class_name Football
extends Node3D
# Fotbal 5 contra 5: alegi echipa, joci cu minge reala, foarfeca, sprint etc.

signal request_menu
signal request_restart

const TEAMS := [
	{"n": "România", "c": Color("facc15"), "s": Color("1d4ed8")},
	{"n": "Brazilia", "c": Color("fde047"), "s": Color("16a34a")},
	{"n": "Argentina", "c": Color("7dd3fc"), "s": Color("f8fafc")},
	{"n": "Germania", "c": Color("f1f5f9"), "s": Color("111827")},
	{"n": "Franța", "c": Color("1e40af"), "s": Color("f8fafc")},
	{"n": "Spania", "c": Color("dc2626"), "s": Color("1e3a8a")},
	{"n": "Italia", "c": Color("2563eb"), "s": Color("f8fafc")},
	{"n": "Anglia", "c": Color("f8fafc"), "s": Color("1e3a8a")},
]
const HALF_LEN := 120.0
const L := 30.0      # jumatate lungime (goluri la z = +-L)
const W := 19.0      # jumatate latime
const GW := 3.65     # jumatate poarta
const GH := 2.4

class FP extends CharacterBody3D:
	var team := 0
	var role := "att"   # gk, def, att
	var home := Vector3.ZERO
	var model: Node3D
	var anim: AnimationPlayer
	var cur := ""
	var face := Vector3(0, 0, -1)
	var slide_t := 0.0
	var feint_t := 0.0
	var spin_t := 0.0
	var flip_t := 0.0
	var shield := 0.0
	var cd := 0.0
	var side_dir := 1.0
	var act_t := 0.0
	var nm := ""

	func play(a: String) -> void:
		if anim != null and cur != a and anim.has_animation(a):
			cur = a
			anim.play(a, 0.15)

var cfg := {}
var team_a := 0
var team_b := 1
var players: Array = []
var ctrl: FP
var ball: RigidBody3D
var cam: Camera3D
var score := [0, 0]
var half := 1
var t_left := HALF_LEN
var state := "kickoff"   # kickoff, play, goal, over
var state_t := 3.0
var charge := 0.0
var charging := false
var shoot_down := false
var msg := ""
var lbl_score: Label
var lbl_msg: Label
var lbl_charge: ProgressBar
var lbl_info: Label
var end_box: Control
var paused := false
var pause_box: Control
var scorer_team := 0
var _switch_t := 0.0
var last_touch := 0
var ai_off := false

func _ready() -> void:
	team_a = int(cfg.get("a", 0))
	team_b = int(cfg.get("b", 1))
	if team_b == team_a:
		team_b = (team_a + 1) % TEAMS.size()
	_build_world()
	_build_players()
	_build_hud()
	_kickoff(0)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

# ---------------- lume ----------------
func _mat(c: Color, rough := 0.9) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = rough
	return m

func _box(pos: Vector3, size: Vector3, col: Color, collide := true, vis := true) -> void:
	var sb := StaticBody3D.new()
	sb.position = pos
	if vis:
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = size
		mi.mesh = bm
		mi.material_override = _mat(col)
		sb.add_child(mi)
	if collide:
		var cs := CollisionShape3D.new()
		var sh := BoxShape3D.new()
		sh.size = size
		cs.shape = sh
		sb.add_child(cs)
	add_child(sb)

func _build_world() -> void:
	var env := WorldEnvironment.new()
	var e := Environment.new()
	e.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var pm := ProceduralSkyMaterial.new()
	pm.sky_top_color = Color("3b82f6")
	pm.sky_horizon_color = Color("bfdbfe")
	sky.sky_material = pm
	e.sky = sky
	e.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	e.ambient_light_energy = 0.9
	env.environment = e
	add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, 30, 0)
	sun.light_energy = 1.1
	add_child(sun)
	# teren (benzi de iarba)
	_box(Vector3(0, -0.5, 0), Vector3(120, 1, 140), Color("14532d"))
	for i in 12:
		var z := -L + 2.5 + i * 5.0
		var col := Color("22a447") if i % 2 == 0 else Color("1c8a3c")
		_box(Vector3(0, 0.005, z), Vector3(W * 2, 0.01, 5.0), col, false)
	# linii
	var white := Color("f8fafc")
	_box(Vector3(0, 0.02, 0), Vector3(W * 2, 0.01, 0.15), white, false)
	_box(Vector3(0, 0.02, -L), Vector3(W * 2, 0.01, 0.15), white, false)
	_box(Vector3(0, 0.02, L), Vector3(W * 2, 0.01, 0.15), white, false)
	_box(Vector3(-W, 0.02, 0), Vector3(0.15, 0.01, L * 2), white, false)
	_box(Vector3(W, 0.02, 0), Vector3(0.15, 0.01, L * 2), white, false)
	for s in [-1.0, 1.0]:
		_box(Vector3(0, 0.02, s * (L - 8)), Vector3(18, 0.01, 0.15), white, false)
		_box(Vector3(-9, 0.02, s * (L - 4)), Vector3(0.15, 0.01, 8), white, false)
		_box(Vector3(9, 0.02, s * (L - 4)), Vector3(0.15, 0.01, 8), white, false)
	var circ := MeshInstance3D.new()
	var tm := TorusMesh.new()
	tm.inner_radius = 5.0
	tm.outer_radius = 5.15
	circ.mesh = tm
	circ.scale = Vector3(1, 0.02, 1)
	circ.position.y = 0.03
	circ.material_override = _mat(white)
	add_child(circ)
	# ziduri invizibile
	_box(Vector3(-W - 0.5, 4, 0), Vector3(1, 8, 80), Color.WHITE, true, false)
	_box(Vector3(W + 0.5, 4, 0), Vector3(1, 8, 80), Color.WHITE, true, false)
	for s in [-1.0, 1.0]:
		var half_w := (W - GW) / 2.0
		_box(Vector3(-GW - half_w, 4, s * (L + 0.5)), Vector3(half_w * 2, 8, 1), Color.WHITE, true, false)
		_box(Vector3(GW + half_w, 4, s * (L + 0.5)), Vector3(half_w * 2, 8, 1), Color.WHITE, true, false)
		# poarta: stalpi, bara, plasa
		var gz: float = s * L
		_box(Vector3(-GW, GH / 2.0, gz), Vector3(0.12, GH, 0.12), white, true)
		_box(Vector3(GW, GH / 2.0, gz), Vector3(0.12, GH, 0.12), white, true)
		_box(Vector3(0, GH, gz), Vector3(GW * 2, 0.12, 0.12), white, true)
		_box(Vector3(0, 4, gz + s * 2.6), Vector3(GW * 2 + 1, 8, 0.3), Color.WHITE, true, false)
		_box(Vector3(-GW - 0.2, 2, gz + s * 1.3), Vector3(0.3, 4, 2.6), Color.WHITE, true, false)
		_box(Vector3(GW + 0.2, 2, gz + s * 1.3), Vector3(0.3, 4, 2.6), Color.WHITE, true, false)
		_box(Vector3(0, GH + 0.3, gz + s * 1.3), Vector3(GW * 2, 0.3, 2.6), Color.WHITE, true, false)
		var net := MeshInstance3D.new()
		var nb := BoxMesh.new()
		nb.size = Vector3(GW * 2, GH, 2.6)
		net.mesh = nb
		var nm := _mat(Color(1, 1, 1, 0.18))
		nm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		net.material_override = nm
		net.position = Vector3(0, GH / 2.0, gz + s * 1.3)
		add_child(net)
	# panouri publicitare si tribune simple
	for s in [-1.0, 1.0]:
		_box(Vector3(s * (W + 1.6), 0.5, 0), Vector3(0.3, 1.0, 62), Color("1e293b"), false)
		for k in 6:
			var c := Color("ef4444") if k % 2 == 0 else Color("3b82f6")
			_box(Vector3(s * (W + 4 + k * 0.9), 1.0 + k * 0.9, 0), Vector3(0.9, 0.4 + k * 0.9, 70), c, false)
	# minge
	ball = RigidBody3D.new()
	ball.mass = 0.43
	ball.linear_damp = 0.35
	ball.angular_damp = 1.2
	ball.collision_layer = 1
	ball.collision_mask = 1
	var pmat := PhysicsMaterial.new()
	pmat.bounce = 0.6
	pmat.friction = 0.5
	ball.physics_material_override = pmat
	var cs := CollisionShape3D.new()
	var sh := SphereShape3D.new()
	sh.radius = 0.25
	cs.shape = sh
	ball.add_child(cs)
	var bm := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.3
	sm.height = 0.6
	bm.mesh = sm
	bm.material_override = _mat(Color("f8fafc"), 0.4)
	ball.add_child(bm)
	for i in 6:
		var spot := MeshInstance3D.new()
		var ss := SphereMesh.new()
		ss.radius = 0.09
		ss.height = 0.18
		spot.mesh = ss
		spot.material_override = _mat(Color("111827"))
		var d := Vector3.ONE.normalized()
		spot.position = [Vector3(1, 0, 0), Vector3(-1, 0, 0), Vector3(0, 1, 0), Vector3(0, -1, 0), Vector3(0, 0, 1), Vector3(0, 0, -1)][i] * 0.22
		ball.add_child(spot)
	ball.continuous_cd = true
	add_child(ball)
	cam = Camera3D.new()
	cam.fov = 60
	cam.current = true
	add_child(cam)
	cam.position = Vector3(14, 11, 0)
	cam.look_at(Vector3.ZERO)

func _build_players() -> void:
	var homes := [
		["gk", Vector3(0, 0, 27.5)],
		["def", Vector3(-7, 0, 15)],
		["def", Vector3(7, 0, 15)],
		["att", Vector3(-6, 0, 4)],
		["att", Vector3(6, 0, 4)],
	]
	var rng := RandomNumberGenerator.new()
	rng.seed = 77
	for tm in 2:
		for i in 5:
			var p := FP.new()
			p.team = tm
			p.role = homes[i][0]
			var h: Vector3 = homes[i][1]
			if tm == 1:
				h = Vector3(-h.x, 0, -h.z)
			p.home = h
			p.position = h
			p.collision_layer = 2
			p.collision_mask = 1 | 2
			var cs := CollisionShape3D.new()
			var cap := CapsuleShape3D.new()
			cap.radius = 0.32
			cap.height = 1.7
			cs.shape = cap
			cs.position.y = 0.85
			p.add_child(cs)
			_dress(p, rng)
			p.face = Vector3(0, 0, -1 if tm == 0 else 1)
			add_child(p)
			players.append(p)
	ctrl = players[3]

func _dress(p: FP, rng: RandomNumberGenerator) -> void:
	var tdef: Dictionary = TEAMS[team_a if p.team == 0 else team_b]
	var col: Color = tdef["c"]
	var scol: Color = tdef["s"]
	if p.role == "gk":
		col = Color("f97316")
		scol = Color("111827")
	var root := Node3D.new()
	p.add_child(root)
	p.model = root
	var pick: String = CharacterBuilder.CIVILIANS[rng.randi() % 6]
	var jersey := true
	var path := "res://assets/characters/%s.gltf" % pick
	var ps = load(path)
	if ps != null:
		var n: Node3D = ps.instantiate()
		n.scale = Vector3.ONE * (1.75 / CharacterBuilder.model_height(n))
		CharacterBuilder.tint(n, {"Shirt": col, "Pants": scol, "Skin": Color(CharacterBuilder.SKINS[rng.randi() % CharacterBuilder.SKINS.size()]), "Hair": Color(CharacterBuilder.HAIR_COLS[rng.randi() % CharacterBuilder.HAIR_COLS.size()])})
		jersey = false
		n.rotation.y = PI
		root.add_child(n)
		var ap := n.find_child("AnimationPlayer", true, false)
		if ap is AnimationPlayer:
			p.anim = ap
			CharacterBuilder.alias_anims(p.anim)
	# tricou + pantaloni (cutii colorate peste model, doar daca nu s-a incarcat modelul)
	if jersey:
		_jersey_boxes(root, col, scol)
	_mark_arrow(p, root)

func _jersey_boxes(root: Node3D, col: Color, scol: Color) -> void:
	var shirt := MeshInstance3D.new()
	var sbm := BoxMesh.new()
	sbm.size = Vector3(0.9, 0.6, 0.62)
	shirt.mesh = sbm
	shirt.material_override = _mat(col)
	shirt.position = Vector3(0, 1.18, 0)
	root.add_child(shirt)
	var shorts := MeshInstance3D.new()
	var shm := BoxMesh.new()
	shm.size = Vector3(0.86, 0.34, 0.58)
	shorts.mesh = shm
	shorts.material_override = _mat(scol)
	shorts.position = Vector3(0, 0.88, 0)
	root.add_child(shorts)

func _mark_arrow(p: FP, root: Node3D) -> void:
	var mk := Label3D.new()
	mk.text = "▼"
	mk.font_size = 80
	mk.pixel_size = 0.01
	mk.modulate = Color("fde047") if p.team == 0 else Color("f87171")
	mk.position = Vector3(0, 2.25, 0)
	mk.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	mk.no_depth_test = true
	mk.visible = false
	mk.name = "Mark"
	root.add_child(mk)
	p.play("idle")

func _build_hud() -> void:
	var cl := CanvasLayer.new()
	add_child(cl)
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = Game.theme_res
	cl.add_child(root)
	lbl_score = Label.new()
	lbl_score.set_anchors_preset(Control.PRESET_CENTER_TOP)
	lbl_score.grow_horizontal = Control.GROW_DIRECTION_BOTH
	lbl_score.position.y = 8
	lbl_score.add_theme_font_size_override("font_size", 30)
	lbl_score.add_theme_color_override("font_outline_color", Color.BLACK)
	lbl_score.add_theme_constant_override("outline_size", 8)
	root.add_child(lbl_score)
	lbl_msg = Label.new()
	lbl_msg.set_anchors_preset(Control.PRESET_CENTER_TOP)
	lbl_msg.grow_horizontal = Control.GROW_DIRECTION_BOTH
	lbl_msg.position.y = 70
	lbl_msg.add_theme_font_size_override("font_size", 46)
	lbl_msg.add_theme_color_override("font_color", Color("fde047"))
	lbl_msg.add_theme_color_override("font_outline_color", Color.BLACK)
	lbl_msg.add_theme_constant_override("outline_size", 10)
	root.add_child(lbl_msg)
	# taste pe marginea stanga, discret
	lbl_info = Label.new()
	lbl_info.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	lbl_info.grow_vertical = Control.GROW_DIRECTION_BOTH
	lbl_info.position.x = 10
	lbl_info.add_theme_font_size_override("font_size", 14)
	lbl_info.add_theme_color_override("font_color", Color(1, 1, 1, 0.85))
	lbl_info.add_theme_color_override("font_outline_color", Color.BLACK)
	lbl_info.add_theme_constant_override("outline_size", 5)
	lbl_info.text = "TASTE\nWASD  mișcare (D = spre poarta adversă →)\nShift  sprint\nF / click  șut\n   (ține = mai tare)\nE  pasă\nQ  alunecare\nV  fentă\nR  roulette\nC  lob\nSpațiu  sare\nÎn aer + F\n  = FOARFECĂ!\nTab  schimbă jucător\nEsc  pauză"
	root.add_child(lbl_info)
	lbl_charge = ProgressBar.new()
	lbl_charge.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	lbl_charge.grow_horizontal = Control.GROW_DIRECTION_BOTH
	lbl_charge.position.y = -40
	lbl_charge.custom_minimum_size = Vector2(240, 14)
	lbl_charge.max_value = 1.0
	lbl_charge.show_percentage = false
	lbl_charge.visible = false
	root.add_child(lbl_charge)
	end_box = Control.new()
	end_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	end_box.visible = false
	root.add_child(end_box)
	pause_box = Control.new()
	pause_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	pause_box.visible = false
	root.add_child(pause_box)
	_menu_buttons(pause_box, "Pauză", true)

func _menu_buttons(box: Control, title: String, resume: bool) -> void:
	for ch in box.get_children():
		ch.queue_free()
	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.55)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.add_child(bg)
	var v := VBoxContainer.new()
	v.set_anchors_preset(Control.PRESET_CENTER)
	v.grow_horizontal = Control.GROW_DIRECTION_BOTH
	v.grow_vertical = Control.GROW_DIRECTION_BOTH
	v.add_theme_constant_override("separation", 12)
	box.add_child(v)
	var l := Label.new()
	l.text = title
	l.add_theme_font_size_override("font_size", 40)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(l)
	if resume:
		var b0 := Button.new()
		b0.text = "Continuă"
		b0.pressed.connect(func(): _set_pause(false))
		v.add_child(b0)
	var b1 := Button.new()
	b1.text = "Revanșă"
	b1.pressed.connect(func(): request_restart.emit())
	v.add_child(b1)
	var b2 := Button.new()
	b2.text = "Meniu"
	b2.pressed.connect(func(): request_menu.emit())
	v.add_child(b2)

func _set_pause(on: bool) -> void:
	paused = on
	pause_box.visible = on
	get_tree().paused = false
	set_physics_process(not on)
	ball.freeze = on

# ---------------- reguli ----------------
func _kickoff(team_start: int) -> void:
	state = "kickoff"
	state_t = 2.5
	ball.freeze = false
	ball.linear_velocity = Vector3.ZERO
	ball.angular_velocity = Vector3.ZERO
	ball.global_position = Vector3(0, 0.3, 0)
	for p in players:
		p.global_position = p.home
		p.velocity = Vector3.ZERO
		p.slide_t = 0.0
		p.flip_t = 0.0
		p.spin_t = 0.0
		p.feint_t = 0.0
	ctrl = players[3]
	_mark()
	msg = "Repriza %d" % half
	_hud()

func _mark() -> void:
	for p in players:
		var m = p.model.get_node_or_null("Mark")
		if m:
			m.visible = (p == ctrl)

func _hud() -> void:
	var mins := int(t_left) / 60
	var secs := int(t_left) % 60
	lbl_score.text = "%s  %d - %d  %s    %d:%02d  (repriza %d/2)" % [TEAMS[team_a]["n"], score[0], score[1], TEAMS[team_b]["n"], mins, secs, half]
	lbl_msg.text = msg

func _goal(for_team: int) -> void:
	score[for_team] += 1
	scorer_team = for_team
	state = "goal"
	state_t = 3.0
	msg = "GOOOL! %s" % TEAMS[team_a if for_team == 0 else team_b]["n"]
	Game.play_ui("hit")

func _end_half() -> void:
	if half == 1:
		half = 2
		t_left = HALF_LEN
		_kickoff(1)
	else:
		state = "over"
		var res := "Egal!"
		if score[0] > score[1]:
			res = "Ai câștigat! 🏆"
		elif score[0] < score[1]:
			res = "Ai pierdut... mai încearcă!"
		msg = ""
		_menu_buttons(end_box, "Final %d - %d\n%s" % [score[0], score[1], res], false)
		end_box.visible = true

# ---------------- intrari ----------------
func _unhandled_input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.pressed and not ev.echo:
		match ev.keycode:
			KEY_ESCAPE:
				if state != "over":
					_set_pause(not paused)
			KEY_TAB:
				_switch_to_best(true)
			KEY_SPACE:
				if ctrl != null and ctrl.is_on_floor():
					ctrl.velocity.y = 7.0
			KEY_E:
				_pass(ctrl)
			KEY_Q:
				_slide(ctrl)
			KEY_V:
				_feint(ctrl)
			KEY_R:
				_roulette(ctrl)
			KEY_C:
				_chip(ctrl)
			KEY_F:
				_start_charge()
	if ev is InputEventKey and not ev.pressed and ev.keycode == KEY_F:
		_release_shot()
	if ev is InputEventMouseButton and ev.button_index == MOUSE_BUTTON_LEFT:
		if ev.pressed:
			_start_charge()
		else:
			_release_shot()

func _start_charge() -> void:
	if state == "over" or paused:
		return
	if not charging:
		charging = true
		charge = 0.0

func _release_shot() -> void:
	if not charging:
		return
	charging = false
	lbl_charge.visible = false
	if ctrl == null:
		return
	if not ctrl.is_on_floor() and _bpos().distance_to(ctrl.global_position + Vector3(0, 1, 0)) < 2.6:
		_scissors(ctrl)
	else:
		_shoot(ctrl, 12.0 + 16.0 * charge, 2.0 + 3.0 * charge)

func _goal_dir(p: FP) -> Vector3:
	return Vector3(0, 0, -1 if p.team == 0 else 1)

func _bpos() -> Vector3:
	return ball.global_position

func _near_ball(p: FP, r := 1.7) -> bool:
	var d := _bpos() - p.global_position
	d.y = 0
	return d.length() < r and _bpos().y < 1.6

func _kick(p: FP, vel: Vector3) -> void:
	ball.linear_velocity = vel
	ball.angular_velocity = Vector3(vel.z, 0, -vel.x) * 0.5
	last_touch = p.team
	p.cd = 0.25
	p.act_t = 0.25

func _aim(p: FP, err := 0.0) -> Vector3:
	# directie spre poarta adversa, mixata cu directia in care priveste jucatorul
	var gz := -L if p.team == 0 else L
	var target := Vector3(clampf(p.global_position.x * 0.2, -2.0, 2.0) + randf_range(-err, err), 0, gz)
	var d := target - p.global_position
	d.y = 0
	var to_goal := d.normalized()
	if p == ctrl:
		return (to_goal * 0.4 + p.face.normalized() * 0.6).normalized() if p.face.length() > 0.1 else to_goal
	return to_goal

func _shoot(p: FP, power: float, lift: float) -> void:
	if not _near_ball(p, 1.8):
		return
	var d := _aim(p, 0.0)
	_kick(p, d * power + Vector3(0, lift, 0))

func _chip(p: FP) -> void:
	if p == null or not _near_ball(p, 1.8):
		return
	var d := _aim(p)
	_kick(p, d * 11.0 + Vector3(0, 8.5, 0))

func _pass(p: FP, to: FP = null) -> void:
	if p == null or not _near_ball(p, 1.9):
		return
	if to == null:
		to = _best_mate(p)
	var d := p.face
	if to != null:
		d = to.global_position + to.velocity * 0.4 - _bpos()
	d.y = 0
	d = d.normalized()
	var dist := 8.0
	if to != null:
		dist = to.global_position.distance_to(p.global_position)
	_kick(p, d * clampf(7.0 + dist * 0.7, 8.0, 22.0) + Vector3(0, 0.6, 0))

func _best_mate(p: FP) -> FP:
	var best: FP = null
	var bs := -1e9
	for q in players:
		if q.team != p.team or q == p or q.role == "gk":
			continue
		var dv: Vector3 = q.global_position - p.global_position
		dv.y = 0
		var dist := dv.length()
		if dist < 3.0 or dist > 24.0:
			continue
		var align := dv.normalized().dot(p.face.normalized()) if p == ctrl else dv.normalized().dot(_goal_dir(p))
		var s := align * 10.0 - dist * 0.2
		if s > bs:
			bs = s
			best = q
	return best

func _slide(p: FP) -> void:
	if p == null or p.slide_t > 0.0 or p.cd > 0.0:
		return
	p.slide_t = 0.5
	p.cd = 1.0

func _feint(p: FP) -> void:
	if p == null or p.feint_t > 0.0:
		return
	p.feint_t = 0.45
	p.shield = 0.45
	p.side_dir = -p.side_dir

func _roulette(p: FP) -> void:
	if p == null or p.spin_t > 0.0:
		return
	p.spin_t = 0.6
	p.shield = 0.8

func _scissors(p: FP) -> void:
	p.flip_t = 0.7
	p.shield = 0.4
	var d := _goal_dir(p)
	_kick(p, d * 27.0 + Vector3(0, 3.0, randf_range(-1.0, 1.0)))
	msg = "FOARFECĂ!"
	state_t = maxf(state_t, 0.0)
	get_tree().create_timer(1.2).timeout.connect(func(): if state == "play": msg = "")

# ---------------- bucla ----------------
func _physics_process(delta: float) -> void:
	if state == "over":
		_camera(delta)
		return
	state_t -= delta
	match state:
		"kickoff":
			msg = "Repriza %d  -  începe în %d" % [half, int(ceilf(state_t))]
			if state_t <= 0.0:
				state = "play"
				msg = ""
		"goal":
			if state_t <= 0.0:
				_kickoff(1 - scorer_team)
		"play":
			t_left -= delta
			if t_left <= 0.0:
				t_left = 0.0
				_end_half()
			_check_goal()
	if charging:
		charge = minf(charge + delta / 1.0, 1.0)
		lbl_charge.value = charge
		lbl_charge.visible = true
	if ball.global_position.y < -5.0 or not ball.global_position.is_finite():
		ball.linear_velocity = Vector3.ZERO
		ball.global_position = Vector3(0, 0.5, 0)
	var live := state == "play" or state == "goal"
	_switch_t -= delta
	if _switch_t <= 0.0 and state == "play":
		_switch_t = 0.35
		_switch_to_best(false)
	for p in players:
		_update_player(p, delta, live)
	_camera(delta)
	_hud()

func _check_goal() -> void:
	var b := _bpos()
	if absf(b.x) < GW and b.y < GH:
		if b.z < -L - 0.2:
			_goal(0)
		elif b.z > L + 0.2:
			_goal(1)

func _switch_to_best(force: bool) -> void:
	var best: FP = null
	var bd := 1e9
	for p in players:
		if p.team != 0 or p.role == "gk":
			continue
		var d: float = p.global_position.distance_to(_bpos())
		if force and p == ctrl:
			continue
		if d < bd:
			bd = d
			best = p
	if best == null or best == ctrl:
		return
	if force or ctrl.global_position.distance_to(_bpos()) > bd + 3.0:
		ctrl = best
		_mark()

func _camera(delta: float) -> void:
	var f := ctrl.global_position.lerp(_bpos(), 0.45)
	f.y = 0
	f.x = clampf(f.x, -6, 6)
	f.z = clampf(f.z, -L + 12, L - 12)
	var tp := f + Vector3(14, 11, 0)
	cam.global_position = cam.global_position.lerp(tp, clampf(delta * 3.0, 0, 1))
	cam.look_at(f + Vector3(-1, 0, 0), Vector3.UP)

func _input_dir() -> Vector3:
	var d := Vector3.ZERO
	# camera laterala: ecranul dreapta = -z (spre poarta adversa)
	if Input.is_key_pressed(KEY_W): d.x -= 1
	if Input.is_key_pressed(KEY_S): d.x += 1
	if Input.is_key_pressed(KEY_A): d.z += 1
	if Input.is_key_pressed(KEY_D): d.z -= 1
	return d.normalized()

func _update_player(p: FP, delta: float, live: bool) -> void:
	p.cd = maxf(p.cd - delta, 0.0)
	p.shield = maxf(p.shield - delta, 0.0)
	p.act_t = maxf(p.act_t - delta, 0.0)
	var want := Vector3.ZERO
	var speed := 6.2
	var sprint := false
	if live and state == "play":
		if p == ctrl and not ai_off:
			want = _input_dir()
			sprint = Input.is_key_pressed(KEY_SHIFT)
			speed = 9.0 if sprint else 6.5
		else:
			var r := _ai(p)
			want = r[0]
			speed = r[1]
			sprint = speed > 7.0
	# actiuni speciale
	if p.slide_t > 0.0:
		p.slide_t -= delta
		want = p.face.normalized()
		speed = 11.0
		if _near_ball(p, 1.5) and p.cd > 0.0 or (_near_ball(p, 1.5) and p.slide_t > 0.0):
			if _bpos().y < 0.6 and p.act_t <= 0.0:
				ball.linear_velocity = p.face.normalized() * 9.0 + Vector3(0, 1, 0)
				last_touch = p.team
				p.act_t = 0.3
	elif p.feint_t > 0.0:
		p.feint_t -= delta
		var right := Vector3(-p.face.z, 0, p.face.x).normalized()
		want = (right * p.side_dir * 1.4 + p.face.normalized() * 0.2).normalized()
		speed = 8.5
	elif p.spin_t > 0.0:
		p.spin_t -= delta
		want = p.face.normalized()
		speed = 6.5
	var tv := want * speed
	p.velocity.x = lerpf(p.velocity.x, tv.x, clampf(delta * 14.0, 0, 1))
	p.velocity.z = lerpf(p.velocity.z, tv.z, clampf(delta * 14.0, 0, 1))
	if p.flip_t > 0.0 and p.is_on_floor():
		pass
	p.velocity.y -= 20.0 * delta
	p.move_and_slide()
	p.global_position.x = clampf(p.global_position.x, -W + 0.4, W - 0.4)
	p.global_position.z = clampf(p.global_position.z, -L - 2.0, L + 2.0)
	var hv := Vector3(p.velocity.x, 0, p.velocity.z)
	if hv.length() > 0.5 and p.slide_t <= 0.0:
		p.face = p.face.lerp(hv.normalized(), clampf(delta * 12.0, 0, 1))
	if p.face.length() < 0.1:
		p.face = Vector3(0, 0, -1)
	# model: orientare + trucuri
	var yaw := atan2(p.face.x, p.face.z)
	if p.spin_t > 0.0:
		yaw += (0.6 - p.spin_t) / 0.6 * TAU
	p.model.rotation.y = yaw
	var tilt := 0.0
	if p.slide_t > 0.0:
		tilt = -1.2
	p.model.rotation.x = lerpf(p.model.rotation.x, tilt, clampf(delta * 14.0, 0, 1))
	if p.flip_t > 0.0:
		p.flip_t -= delta
		p.model.rotation.x = -(0.7 - p.flip_t) / 0.7 * TAU
	elif p.slide_t <= 0.0 and absf(p.model.rotation.x) > 0.01 and p.flip_t <= 0.0:
		p.model.rotation.x = lerpf(p.model.rotation.x, 0.0, clampf(delta * 14.0, 0, 1))
	if hv.length() > 5.5:
		p.play("sprint")
	elif hv.length() > 0.8:
		p.play("walk")
	else:
		p.play("idle")
	# atingeri de minge (dribling)
	if live and state == "play" and p.cd <= 0.0:
		_touch(p, hv)

func _touch(p: FP, hv: Vector3) -> void:
	var rel := _bpos() - p.global_position
	rel.y = 0
	if rel.length() > 0.85 or _bpos().y > 0.9:
		return
	# alt jucator cu scut protejeaza mingea
	for q in players:
		if q != p and q.team != p.team and q.shield > 0.0 and (q.global_position - _bpos()).length() < 1.3:
			return
	if p.role == "gk" and (_bpos().z - p.global_position.z) * (1 if p.team == 0 else -1) < 1.0 and ball.linear_velocity.length() > 4.0:
		# portarul prinde / respinge
		var d := Vector3(randf_range(-0.6, 0.6), 0, 1.0 if p.team == 1 else -1.0).normalized()
		_kick(p, d * 15.0 + Vector3(0, 4, 0))
		return
	if hv.length() > 1.0:
		var bv := ball.linear_velocity
		var carry := hv * 1.18
		ball.linear_velocity = Vector3(carry.x, bv.y, carry.z)
		last_touch = p.team
	elif p.role == "gk":
		pass

func _ai(p: FP) -> Array:
	var b := _bpos()
	var own_goal_z := L if p.team == 0 else -L
	var fwd := _goal_dir(p)
	if p.role == "gk":
		var tx := b.x * 0.5
		var toward := ball.linear_velocity.z * (1.0 if p.team == 0 else -1.0)
		if toward > 3.0:
			var t := absf(own_goal_z - b.z) / maxf(absf(ball.linear_velocity.z), 0.1)
			tx = b.x + ball.linear_velocity.x * t
		tx = clampf(tx, -GW + 0.5, GW - 0.5)
		var tz: float = own_goal_z - fwd.z * -1.6
		tz = own_goal_z + fwd.z * 1.8
		if absf(b.z - own_goal_z) < 9.0 and absf(b.x) < 8.0 and ball.linear_velocity.length() < 3.0:
			# iese sa respinga mingea
			tx = b.x
			tz = b.z
		var dv := Vector3(tx - p.global_position.x, 0, tz - p.global_position.z)
		if dv.length() < 0.3:
			return [Vector3.ZERO, 0.0]
		return [dv.normalized(), 6.8]
	# cine alearga la minge in echipa
	var chaser: FP = null
	var cd2 := 1e9
	var second: FP = null
	var sd := 1e9
	for q in players:
		if q.team != p.team or q.role == "gk" or (q == ctrl and not ai_off):
			continue
		var d: float = q.global_position.distance_to(b)
		if d < cd2:
			second = chaser
			sd = cd2
			chaser = q
			cd2 = d
		elif d < sd:
			second = q
			sd = d
	if p == chaser:
		var d := b - p.global_position
		d.y = 0
		if d.length() < 1.0 and p.cd <= 0.0 and _bpos().y < 1.0:
			var dg: float = absf(p.global_position.z - (-L if p.team == 0 else L))
			var r := randf()
			if dg < 19.0 and r < 0.55:
				_kick(p, _aim(p, 2.8) * (17.0 + randf() * 8.0) + Vector3(0, 1.0 + randf() * 2.0, 0))
			elif r < 0.8 and dg > 12.0:
				var m := _best_mate(p)
				if m != null:
					_pass(p, m)
			p.cd = 0.4
		if d.length() < 1.0:
			# conduce mingea spre poarta
			var gz := Vector3(clampf(b.x, -6, 6) * 0.8, 0, -L if p.team == 0 else L)
			var dir := (gz - p.global_position)
			dir.y = 0
			return [dir.normalized(), 6.4]
		var lead := b + ball.linear_velocity * 0.25
		var dv := lead - p.global_position
		dv.y = 0
		return [dv.normalized(), 7.4]
	var target := p.home
	if p == second:
		target = b + fwd * 5.0 + Vector3(-3 if p.home.x < 0 else 3, 0, 0)
	else:
		var shift := clampf((b.z - p.home.z) * 0.35, -9, 9)
		target = p.home + Vector3(0, 0, shift)
	var dv := target - p.global_position
	dv.y = 0
	if dv.length() < 0.6:
		return [Vector3.ZERO, 0.0]
	return [dv.normalized(), 5.8]
