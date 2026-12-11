class_name SpaceRocket
extends Car
# Racheta spatiala: Spatiu = motor sus, Ctrl = coboara, W/S/A/D = deplasare. Peste ~600 m e spatiu.

var vy := 0.0
var cd := 0.0
const LASER := {"id": "rocketgun", "name": ["Tun spațial", "Space cannon"], "dmg": 90.0, "rate": 2.0, "mag": 99, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 400.0, "kind": "rocket", "auto": false, "color": Color("22d3ee"), "len": 1.0, "sfx": "boom", "zoom": 1.0, "splash": 7.0}

func drive_input(pl: Player, delta: float) -> void:
	cd = maxf(0.0, cd - delta)
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("fire") and cd <= 0.0 and not wrecked:
		cd = 0.5
		var d := -pl.cam.global_basis.z
		arena.shoot(pl, LASER, global_position + Vector3(0, 6.0, 0) + d * 6.0, d)

func _ready() -> void:
	follow_cam = false
	cam_dist = 18.0
	max_hp = 300.0
	hp = max_hp
	vname = ["Rachetă spațială", "Space rocket"]
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(3.0, 9.0, 3.0)
	cs.shape = bs
	cs.position.y = 4.5
	add_child(cs)
	var B := CharacterBuilder
	B.cyl(self, 1.3, 7.0, Color("f8fafc"), Vector3(0, 4.0, 0))
	B.cone(self, 1.3, 3.0, Color("ef4444"), Vector3(0, 9.0, 0))
	B.cyl(self, 1.32, 1.0, Color("ef4444"), Vector3(0, 2.0, 0))
	B.sphere(self, 0.55, Color("38bdf8"), Vector3(0, 6.0, -1.1), Vector3(1, 1, 0.6))
	for i in 3:
		var a := TAU * i / 3.0
		B.box(self, Vector3(0.2, 2.6, 1.8), Color("ef4444"), Vector3(cos(a) * 1.6, 1.4, sin(a) * 1.6), Vector3(0, -a, 0))
	B.cone(self, 0.9, 1.4, Color("f97316"), Vector3(0, -0.3, 0), Vector3(PI, 0, 0), 8)
	_add_marker(10.5)

func _physics_process(delta: float) -> void:
	if wrecked:
		velocity = Vector3(0, velocity.y - 24.0 * delta, 0)
		move_and_slide()
		return
	var lift := 0.0
	var thr := 0.0
	var st := 0.0
	if driver != null:
		lift = (1.0 if Input.is_action_pressed("jump") else 0.0) - (1.0 if Input.is_action_pressed("dive") else 0.0)
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
	var alt := global_position.y
	var vmax := 40.0 + clampf(alt / 10.0, 0.0, 160.0)
	if driver != null and lift != 0.0:
		vy = move_toward(vy, lift * vmax, 22.0 * delta)
	elif alt > 1.0:
		vy = move_toward(vy, -9.0 if alt < 600.0 else 0.0, 6.0 * delta)
	else:
		vy = maxf(vy, 0.0)
	speed = move_toward(speed, thr * (30.0 + clampf(alt / 15.0, 0.0, 120.0)), 18.0 * delta)
	rotation.y += st * 1.0 * delta
	var fwd := -global_basis.z
	velocity = Vector3(fwd.x * speed, vy, fwd.z * speed)
	move_and_slide()
	if is_on_floor():
		if vy < -14.0:
			take_damage(absf(vy) * 8.0)
		vy = 0.0
	if driver != null:
		driver.global_position = global_position + Vector3(0, 5.0, 0)
