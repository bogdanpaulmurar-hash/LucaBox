class_name Heli
extends Car
# Elicopter: Spatiu urca, Ctrl coboara, W/S inainte/inapoi, A/D vireaza.

var rotor: Node3D
var tail_rotor: Node3D
var vy := 0.0
var _yaw_rate := 0.0
var cd := 0.0
const MISSILE := {"id": "hmissile", "name": ["Rachetă", "Missile"], "dmg": 100.0, "rate": 1.0, "mag": 99, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 250.0, "kind": "rocket", "auto": false, "color": Color("f97316"), "len": 1.0, "sfx": "boom", "zoom": 1.0, "splash": 6.0}

func drive_input(pl: Player, delta: float) -> void:
	cd = maxf(0.0, cd - delta)
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("fire") and cd <= 0.0 and not wrecked:
		cd = 1.2
		var d := -pl.cam.global_basis.z
		arena.shoot(pl, MISSILE, global_position + Vector3(0, 1.0, 0) + d * 5.0, d)

func _ready() -> void:
	follow_cam = true
	max_hp = 200.0
	hp = max_hp
	cam_dist = 11.0
	vname = ["Elicopter", "Helicopter"]
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(2.0, 1.8, 4.0)
	cs.shape = bs
	cs.position.y = 1.0
	add_child(cs)
	var B := CharacterBuilder
	B.sphere(self, 1.2, Color("2563eb"), Vector3(0, 1.3, 0), Vector3(0.9, 0.9, 1.4))
	B.sphere(self, 0.8, Color("93c5fd"), Vector3(0, 1.5, -0.9), Vector3(1.0, 0.8, 1.0))
	B.box(self, Vector3(0.35, 0.35, 3.2), Color("1d4ed8"), Vector3(0, 1.5, 2.6))
	for x in [-0.9, 0.9]:
		B.box(self, Vector3(0.12, 0.12, 3.0), Color("1f2937"), Vector3(x, 0.15, 0))
		B.box(self, Vector3(0.1, 0.9, 0.1), Color("1f2937"), Vector3(x, 0.55, -0.8))
		B.box(self, Vector3(0.1, 0.9, 0.1), Color("1f2937"), Vector3(x, 0.55, 0.8))
	rotor = Node3D.new()
	rotor.position = Vector3(0, 2.6, 0)
	add_child(rotor)
	B.box(rotor, Vector3(7.0, 0.06, 0.3), Color("1f2937"), Vector3.ZERO)
	B.box(rotor, Vector3(0.3, 0.06, 7.0), Color("1f2937"), Vector3.ZERO)
	tail_rotor = Node3D.new()
	tail_rotor.position = Vector3(0.25, 1.7, 4.1)
	add_child(tail_rotor)
	B.box(tail_rotor, Vector3(0.05, 1.4, 0.2), Color("1f2937"), Vector3.ZERO)
	_add_marker(3.0)

func _physics_process(delta: float) -> void:
	if wrecked:
		velocity = Vector3(0, velocity.y - 24.0 * delta, 0)
		move_and_slide()
		return
	var thr := 0.0
	var st := 0.0
	var lift := 0.0
	if driver != null:
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
		lift = (1.0 if Input.is_action_pressed("jump") else 0.0) - (1.0 if Input.is_action_pressed("dive") else 0.0)
	var flying := driver != null and (global_position.y > 0.4 or lift > 0.0)
	var rot_speed := 12.0 if flying else 0.0
	if driver != null:
		rot_speed = 25.0
	rotor.rotation.y += rot_speed * delta
	tail_rotor.rotation.x += rot_speed * delta
	speed = move_toward(speed, thr * 22.0 * Game.speed_mult, 10.0 * delta)
	vy = move_toward(vy, lift * 9.0 if driver != null else -4.0, 12.0 * delta)
	if global_position.y > 60.0 and vy > 0.0:
		vy = 0.0
	_yaw_rate = move_toward(_yaw_rate, st * 1.4, 4.0 * delta)
	rotation.y += _yaw_rate * delta
	var fwd := -global_basis.z
	velocity = Vector3(fwd.x * speed, vy, fwd.z * speed)
	move_and_slide()
	if is_on_floor() and vy < 0.0:
		if vy < -10.0:
			take_damage(absf(vy) * 5.0)
		vy = 0.0
		speed = move_toward(speed, 0.0, 20.0 * delta)
	rotation.x = lerpf(rotation.x, -thr * 0.12, minf(1.0, delta * 3.0))
	if driver != null:
		driver.global_position = global_position + Vector3(0, 1.0, 0)
