class_name Bot
extends Fighter
# Jucator controlat de calculator.

var skill := 0.5
var target: Fighter
var path: Array = []
var path_i := 0
var think_t := 0.0
var repath_t := 0.0
var strafe := 1.0
var strafe_t := 0.0
var wander_to := Vector3.ZERO
var stuck_t := 0.0
var last_pos := Vector3.ZERO
var label: Label3D

func _ready() -> void:
	super._ready()
	base_speed = randf_range(5.0, 6.0)
	label = Label3D.new()
	label.text = display_name
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.position = Vector3(0, 2.5, 0)
	label.pixel_size = 0.006
	label.font_size = 40
	label.outline_size = 12
	label.no_depth_test = false
	add_child(label)
	last_pos = global_position

func revive(pos: Vector3) -> void:
	super.revive(pos)
	equip(randi() % Weapons.combat_count())
	path.clear()
	target = null

func _pick_target() -> void:
	var best: Fighter = null
	var bd := 45.0
	for f in arena.fighters:
		if f == self or not f.alive:
			continue
		var d := global_position.distance_to(f.global_position)
		if d < bd and _los(f):
			bd = d
			best = f
	if best == null and target and is_instance_valid(target) and target.alive and global_position.distance_to(target.global_position) < 30.0:
		return
	target = best

func _los(f: Fighter) -> bool:
	var q := PhysicsRayQueryParameters3D.create(eye_pos(), f.global_position + Vector3(0, 1.1, 0), Game.L_WORLD)
	return get_world_3d().direct_space_state.intersect_ray(q).is_empty()

func _follow(dest: Vector3, delta: float) -> void:
	repath_t -= delta
	if repath_t <= 0.0 or path.is_empty():
		repath_t = 0.7
		path = arena.find_path(global_position, dest)
		path_i = 0
	while path_i < path.size() - 1 and Vector2(path[path_i].x - global_position.x, path[path_i].z - global_position.z).length() < 0.9:
		path_i += 1
	if path_i < path.size():
		var to: Vector3 = path[path_i] - global_position
		to.y = 0.0
		if to.length() > 0.3:
			want_dir = to.normalized()

func _face(to: Vector3, delta: float, speed := 8.0) -> void:
	var yaw := atan2(-to.x, -to.z)
	rotation.y = lerp_angle(rotation.y, yaw, minf(1.0, delta * speed))

func _think(delta: float) -> void:
	want_dir = Vector3.ZERO
	want_jump = false
	sprint = false
	think_t -= delta
	if think_t <= 0.0:
		think_t = randf_range(0.25, 0.5)
		_pick_target()
	strafe_t -= delta
	if strafe_t <= 0.0:
		strafe_t = randf_range(0.8, 2.0)
		strafe = -strafe
	var moving := false
	if target and is_instance_valid(target) and target.alive:
		var to := target.global_position - global_position
		var flat := Vector3(to.x, 0, to.z)
		var d := flat.length()
		var vis := _los(target)
		aim_pitch = atan2(target.global_position.y + 1.1 - eye_pos().y, maxf(d, 0.1))
		if vis:
			_face(flat, delta, 4.0 + skill * 6.0)
			var side := flat.normalized().cross(Vector3.UP) * strafe
			if d > 16.0:
				_follow(target.global_position, delta)
			elif d < 5.0:
				want_dir = -flat.normalized() * 0.8 + side * 0.5
			else:
				want_dir = side * 0.7
			moving = true
			var ang := absf(angle_difference(rotation.y, atan2(-flat.x, -flat.z)))
			if ang < 0.2 and d < weapon().range * 0.8:
				var err := (1.0 - skill) * 0.07 + d * 0.0012
				var aim := (target.global_position + Vector3(randfn(0, err * d), 1.1 + randfn(0, err * d * 0.5), randfn(0, err * d))) - eye_pos()
				if try_fire(eye_pos(), aim.normalized()):
					pass
		else:
			_follow(target.global_position, delta)
			moving = true
			if want_dir.length() > 0.1:
				_face(want_dir, delta)
	else:
		if wander_to == Vector3.ZERO or global_position.distance_to(wander_to) < 2.0:
			wander_to = arena.random_spawn()
			path.clear()
		_follow(wander_to, delta)
		moving = true
		aim_pitch = 0.0
		if want_dir.length() > 0.1:
			_face(want_dir, delta)
	# blocat?
	stuck_t += delta
	if stuck_t > 1.0:
		stuck_t = 0.0
		if moving and global_position.distance_to(last_pos) < 0.5:
			want_jump = true
			wander_to = Vector3.ZERO
			path.clear()
		last_pos = global_position
	if ammo < weapon().mag / 3 and (target == null or not is_instance_valid(target)):
		start_reload()
