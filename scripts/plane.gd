class_name Airplane
extends Car
# Avion: W/S motor, A/D vireaza, Spatiu = nas in sus, Ctrl = nas in jos. Avionul de lupta trage rachete (click).

var fighter := false
var thr_level := 0.0
var vy := 0.0
var vmax := 70.0
var take_off := 36.0
var cd := 0.0
var prop: Node3D
var roll := 0.0
const MISSILE := {"id": "missile", "name": ["Rachetă", "Missile"], "dmg": 90.0, "rate": 1.0, "mag": 99, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 400.0, "kind": "rocket", "auto": false, "color": Color("f97316"), "len": 1.0, "sfx": "boom", "zoom": 1.0, "splash": 6.0}

func _ready() -> void:
	follow_cam = true
	cam_dist = 16.0
	max_hp = 180.0 if fighter else 260.0
	hp = max_hp
	vname = ["Avion de luptă", "Fighter jet"] if fighter else ["Avion", "Airplane"]
	vmax = 110.0 if fighter else 70.0
	take_off = 48.0 if fighter else 34.0
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(3.0, 2.0, 8.0)
	cs.shape = bs
	cs.position.y = 1.2
	add_child(cs)
	var B := CharacterBuilder
	var c := body_color
	if fighter:
		var g := Color("64748b")
		B.cyl(self, 0.7, 8.0, g, Vector3(0, 1.3, 0), Vector3(PI / 2, 0, 0))
		B.cone(self, 0.7, 2.4, g.darkened(0.2), Vector3(0, 1.3, -5.1), Vector3(-PI / 2, 0, 0), 10)
		B.sphere(self, 0.6, Color("38bdf8"), Vector3(0, 1.9, -1.4), Vector3(0.8, 0.8, 1.8))
		for s in [-1, 1]:
			B.box(self, Vector3(3.6, 0.1, 2.6), g.lightened(0.1), Vector3(2.0 * s, 1.2, 0.6), Vector3(0, 0.5 * s, 0))
			B.box(self, Vector3(1.6, 0.1, 1.2), g.lightened(0.1), Vector3(0.9 * s, 1.3, 3.4))
			B.box(self, Vector3(0.1, 1.4, 1.2), g, Vector3(0.5 * s, 2.0, 3.3), Vector3(0, 0, 0.2 * s))
			
			B.cyl(self, 0.09, 1.4, Color("ef4444"), Vector3(1.9 * s, 0.95, -0.1), Vector3(PI / 2, 0, 0))
	else:
		B.cyl(self, 1.1, 11.0, Color("f8fafc"), Vector3(0, 1.6, 0), Vector3(PI / 2, 0, 0))
		B.cone(self, 1.1, 2.4, Color("f8fafc"), Vector3(0, 1.6, -6.7), Vector3(-PI / 2, 0, 0), 12)
		B.sphere(self, 0.8, Color("38bdf8"), Vector3(0, 2.0, -4.6), Vector3(1.0, 0.6, 1.5))
		B.cyl(self, 1.12, 0.3, c, Vector3(0, 1.6, 1.5), Vector3(PI / 2, 0, 0))
		for s in [-1, 1]:
			B.box(self, Vector3(6.5, 0.18, 2.6), Color("e2e8f0"), Vector3(3.8 * s, 1.1, 0.5))
			B.box(self, Vector3(2.4, 0.14, 1.4), Color("e2e8f0"), Vector3(1.6 * s, 1.7, 5.0))
			B.cyl(self, 0.4, 1.4, Color("94a3b8"), Vector3(2.8 * s, 0.8, -0.6), Vector3(PI / 2, 0, 0))
			for i in 5:
				B.box(self, Vector3(0.04, 0.3, 0.4), Color("0ea5e9"), Vector3(1.12 * s, 1.9, -3.0 + i * 1.1))
		B.box(self, Vector3(0.18, 2.2, 1.8), c, Vector3(0, 2.7, 5.2))
	for z in [-1.5, 1.5]:
		for x in [-0.9, 0.9]:
			B.cyl(self, 0.3, 0.2, Color("111827"), Vector3(x, 0.3, z), Vector3(0, 0, PI / 2))
	prop = Node3D.new()
	prop.position = Vector3(0, 1.4, -6.1 if not fighter else -6.4)
	add_child(prop)
	_add_marker(3.5)

func drive_input(pl: Player, delta: float) -> void:
	cd = maxf(0.0, cd - delta)
	if fighter and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("fire") and cd <= 0.0 and not wrecked:
		cd = 0.7
		var d := -global_basis.z
		arena.shoot(pl, MISSILE, global_position + Vector3(0, 1.2, 0) + d * 7.0, d)

func _physics_process(delta: float) -> void:
	if wrecked:
		velocity = Vector3(0, velocity.y - 30.0 * delta, 0)
		move_and_slide()
		return
	var thr := 0.0
	var st := 0.0
	var pitch_in := 0.0
	if driver != null:
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
		pitch_in = (1.0 if Input.is_action_pressed("jump") else 0.0) - (1.0 if Input.is_action_pressed("dive") else 0.0)
	thr_level = clampf(thr_level + thr * 0.5 * delta, 0.0, 1.0)
	if driver == null:
		thr_level = 0.0
	var on_ground := is_on_floor() or global_position.y < 0.15
	var target := thr_level * vmax * maxf(Game.speed_mult, 0.8)
	speed = move_toward(speed, target, (22.0 if fighter else 14.0) * delta)
	if on_ground and thr_level < 0.05:
		speed = move_toward(speed, 0.0, 12.0 * delta)
	var flying_speed := speed > take_off * 0.85
	if flying_speed and (pitch_in > 0.0 or not on_ground):
		var climb := pitch_in * 16.0 * clampf(speed / vmax + 0.3, 0.0, 1.0)
		vy = move_toward(vy, climb - (0.0 if speed > take_off else (take_off - speed) * 0.8), 18.0 * delta)
	elif not on_ground:
		vy -= 30.0 * delta
	else:
		vy = 0.0
	if speed < take_off * 0.7 and not on_ground:
		vy -= 12.0 * delta
	vy = clampf(vy, -40.0, 40.0)
	var turn_rate := st * (0.9 if not on_ground else 0.5) * clampf(speed / 30.0, 0.0, 1.0)
	rotation.y += turn_rate * delta
	roll = lerpf(roll, st * 0.7 if not on_ground else 0.0, minf(1.0, delta * 3.0))
	var fwd := -global_basis.z
	velocity = Vector3(fwd.x * speed, vy, fwd.z * speed)
	move_and_slide()
	if is_on_floor():
		if vy < -12.0:
			take_damage(absf(vy) * 6.0)
		vy = 0.0
	if get_slide_collision_count() > 0 and not is_on_floor() and speed > 12.0:
		take_damage(speed * 1.5)
		speed *= 0.3
	rotation.x = lerpf(rotation.x, clampf(vy / maxf(speed, 20.0), -0.6, 0.6), minf(1.0, delta * 3.0))
	rotation.z = roll
	if hp < max_hp * 0.35:
		smoke_t -= delta
		if smoke_t <= 0.0:
			smoke_t = 0.3
			arena._burst(global_position + Vector3(0, 1.5, 3.0), Vector3.UP, Color("52525b"), 3, 0.4, 2.5, 1.2)
	if driver != null:
		driver.global_position = global_position + Vector3(0, 1.2, 0)

