class_name Player
extends Fighter

var yaw := 0.0
var pitch := 0.0
var pivot: Node3D
var arm: SpringArm3D
var cam: Camera3D
var fov_target := 75.0
var first_person := false
var auto_fp := false
var prev_w := 0
var car
var gren_cd := 0.0

func _ready() -> void:
	super._ready()
	base_speed = 6.5
	pivot = Node3D.new()
	pivot.position = Vector3(0, 1.6, 0)
	add_child(pivot)
	arm = SpringArm3D.new()
	arm.spring_length = 3.6
	arm.collision_mask = Game.L_WORLD
	arm.margin = 0.3
	arm.position = Vector3(0.65, 0.2, 0)
	pivot.add_child(arm)
	cam = Camera3D.new()
	cam.fov = 75.0
	cam.near = 0.05
	arm.add_child(cam)
	cam.make_current()

func _unhandled_input(e: InputEvent) -> void:
	if arena.paused_ui or arena.ended:
		return
	if e is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var s: float = 0.0024 * Game.sens * (0.45 if Input.is_action_pressed("aim") else 1.0)
		yaw -= e.relative.x * s
		pitch = clampf(pitch - e.relative.y * s, deg_to_rad(-65), deg_to_rad(70))
	elif e is InputEventMouseButton and e.pressed:
		if arena.build_mode:
			return
		if e.button_index == MOUSE_BUTTON_WHEEL_UP:
			equip(weapon_idx - 1)
		elif e.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			equip(weapon_idx + 1)
	elif e is InputEventKey and e.pressed and not e.echo:
		if arena.quiz_open or arena.build_mode:
			return
		if e.is_action_pressed("chute") and not driving and not is_on_floor() and not in_water:
			if not chute:
				glide = arena.has_method("on_mountain") and arena.on_mountain(global_position)
			set_chute(not chute)
		if e.physical_keycode == KEY_0 or e.physical_keycode == KEY_KP_0:
			equip(Weapons.LIST.size() - 2)
		var n: int = e.physical_keycode - KEY_1
		if n >= 0 and n < 9 and n < Weapons.LIST.size():
			equip(n)

func set_view(fp: bool) -> void:
	first_person = fp
	arm.spring_length = 0.0 if fp else 3.6
	arm.position = Vector3(0, 0.15, -0.25) if fp else Vector3(0.65, 0.2, 0)
	model.get_node("Head").visible = not fp

func _think(delta: float) -> void:
	var target_fov := 75.0
	if driving and car != null:
		target_fov = 75.0 + clampf(absf(car.speed) / 70.0, 0.0, 1.0) * 28.0
	cam.fov = lerpf(cam.fov, target_fov, minf(1.0, delta * 3.0))
	gren_cd = maxf(0.0, gren_cd - delta)
	if driving and car != null and car.follow_cam:
		yaw = lerp_angle(yaw, car.rotation.y, minf(1.0, delta * 1.5))
	rotation.y = yaw
	pivot.rotation.x = pitch
	aim_pitch = pitch
	if Input.is_action_just_pressed("grenade") and gren_cd <= 0.0 and not driving and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		gren_cd = 3.0
		var g := Grenade.new()
		g.arena = arena
		g.thrower = self
		arena.add_child(g)
		var d := -cam.global_basis.z
		g.global_position = global_position + Vector3(0, 1.6, 0) + (-global_basis.z) * 0.8
		g.linear_velocity = d * 16.0 + Vector3(0, 3.5, 0)
		Game.play_sfx("hit", arena, g.global_position)
	var v := Input.get_vector("left", "right", "forward", "back")
	if driving and car != null and car.has_method("drive_input"):
		car.drive_input(self, delta)
	want_dir = (global_transform.basis * Vector3(v.x, 0, v.y)).normalized() * minf(v.length(), 1.0)
	want_jump = Input.is_action_pressed("jump")
	sprint = Input.is_action_pressed("sprint") and v.y < 0.1
	dive = Input.is_action_pressed("dive")
	if Input.is_action_just_pressed("knife"):
		if weapon().kind == "melee":
			equip(prev_w)
		else:
			prev_w = weapon_idx
			equip(Weapons.LIST.size() - 1)
	if Input.is_action_just_pressed("view"):
		auto_fp = false
		set_view(not first_person)
	if Input.is_action_just_pressed("next_weapon"):
		equip(weapon_idx + 1)
	if Input.is_action_just_pressed("prev_weapon"):
		equip(weapon_idx - 1)
	if Input.is_action_just_pressed("reload"):
		start_reload()
	var w := weapon()
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var want_fire: bool = Input.is_action_pressed("fire") if w.auto else Input.is_action_just_pressed("fire")
		if want_fire and not arena.build_mode and not driving:
			var d := -cam.global_basis.z
			try_fire(cam.global_position + d * 2.2, d)
		fov_target = 75.0 / (w.zoom if Input.is_action_pressed("aim") else 1.0)
	cam.fov = lerpf(cam.fov, fov_target, minf(1.0, delta * 12.0))

func revive(pos: Vector3) -> void:
	super.revive(pos)
	yaw = randf() * TAU
