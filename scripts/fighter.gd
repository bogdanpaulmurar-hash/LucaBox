class_name Fighter
extends CharacterBody3D
# Baza pentru jucator si boti.

const GRAVITY := 24.0

var arena: Node
var display_name := ""
var look := {}
var model: Node3D
var weapon_node: Node3D
var col: CollisionShape3D
var hp := 100.0
var max_hp := 100.0
var alive := true
var kills := 0
var deaths := 0
var weapon_idx := 0
var ammo := 0
var cooldown := 0.0
var reload_left := 0.0
var aim_pitch := 0.0
var want_dir := Vector3.ZERO
var want_jump := false
var sprint := false
var dive := false
var driving := false
var in_water := false
var chute := false
var glide := false
var jet := false
var tags := 0
var jet_node: Node3D
var jet_flame: Node3D
var chute_node: Node3D
var base_speed := 6.0
var slow_t := 0.0
var invul_t := 0.0
var since_hit := 99.0
var respawn_t := 0.0
var dmg_mult := 1.0
var _walk_t := 0.0

func setup(a: Node, nm: String, lk: Dictionary) -> void:
	arena = a
	display_name = nm
	look = lk

func _ready() -> void:
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD | Game.L_BODY
	col = CollisionShape3D.new()
	var cs := CapsuleShape3D.new()
	cs.radius = 0.35
	cs.height = 1.8
	col.shape = cs
	col.position.y = 0.9
	add_child(col)
	model = CharacterBuilder.build(look)
	add_child(model)
	equip(weapon_idx)

func equip(i: int) -> void:
	weapon_idx = posmod(i, Weapons.LIST.size())
	var w: Dictionary = Weapons.LIST[weapon_idx]
	weapon_node = CharacterBuilder.attach_weapon(model, w)
	ammo = w.mag
	reload_left = 0.0
	cooldown = 0.2

func weapon() -> Dictionary:
	return Weapons.LIST[weapon_idx]

func muzzle_pos() -> Vector3:
	var m := weapon_node.get_node_or_null("Muzzle")
	return m.global_position if m else global_position + Vector3(0, 1.4, 0)

func eye_pos() -> Vector3:
	return global_position + Vector3(0, 1.55, 0)

func _think(_d: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	cooldown = maxf(0.0, cooldown - delta)
	invul_t = maxf(0.0, invul_t - delta)
	slow_t = maxf(0.0, slow_t - delta)
	since_hit += delta
	if reload_left > 0.0:
		reload_left -= delta
		if reload_left <= 0.0:
			ammo = weapon().mag
	if not alive:
		respawn_t -= delta
		if respawn_t <= 0.0 and not arena.ended:
			arena.respawn(self)
		velocity = Vector3.ZERO
		return
	if since_hit > 6.0 and hp < max_hp:
		hp = minf(max_hp, hp + 12.0 * delta)
	if arena.ended:
		want_dir = Vector3.ZERO
		want_jump = false
	else:
		_think(delta)
		if driving:
			velocity = Vector3.ZERO
			return
	in_water = arena.is_water_at(global_position + Vector3(0, 0.2, 0))
	var spd := base_speed * (1.6 if sprint else 1.0) * (0.55 if slow_t > 0.0 else 1.0) * (0.6 if in_water else 1.0)
	if chute:
		spd = 14.0 if glide else 9.0
	if jet and not is_on_floor() and not in_water:
		spd = 55.0 if sprint else 28.0
	var on_floor := is_on_floor()
	var accel := 40.0 if on_floor else 12.0
	velocity.x = move_toward(velocity.x, want_dir.x * spd, accel * delta)
	velocity.z = move_toward(velocity.z, want_dir.z * spd, accel * delta)
	if in_water:
		var target := clampf((-0.75 - global_position.y) * 2.0, -1.5, 1.5)
		if want_jump:
			target = 4.0
		elif dive:
			target = -3.5
		velocity.y = move_toward(velocity.y, target, 18.0 * delta)
	elif jet and (want_jump or not on_floor):
		var tgt := 16.0 if want_jump else (-9.0 if dive else -1.0)
		velocity.y = move_toward(velocity.y, tgt, 45.0 * delta)
		if chute:
			set_chute(false)
	elif on_floor:
		if want_jump:
			velocity.y = 8.0
	else:
		velocity.y -= GRAVITY * delta
		if chute:
			velocity.y = maxf(velocity.y, (-2.0 if glide else -4.5) if global_position.y < 450.0 else -60.0)
	if chute and (on_floor or in_water):
		set_chute(false)
	if jet_flame != null:
		jet_flame.visible = jet and want_jump and not on_floor
	move_and_slide()
	# animatie
	var hs := Vector2(velocity.x, velocity.z).length()
	_walk_t += hs * delta * 1.6
	var sw := sin(_walk_t) * 0.7 * clampf(hs / 5.0, 0.0, 1.0)
	CharacterBuilder.kenney_anim(model, hs, sprint)
	model.get_node("LegL").rotation.x = sw
	model.get_node("LegR").rotation.x = -sw
	model.get_node("ArmR").rotation.x = PI / 2 + aim_pitch
	model.get_node("ArmL").rotation.x = PI / 2 + aim_pitch - 0.2

func set_jet(on: bool) -> void:
	jet = on
	if on and jet_node == null:
		jet_node = Node3D.new()
		var B := CharacterBuilder
		B.box(jet_node, Vector3(0.5, 0.7, 0.25), Color("9ca3af"), Vector3(0, 1.25, 0.32))
		B.box(jet_node, Vector3(0.14, 0.55, 0.14), Color("dc2626"), Vector3(0.14, 1.2, 0.5))
		B.box(jet_node, Vector3(0.14, 0.55, 0.14), Color("dc2626"), Vector3(-0.14, 1.2, 0.5))
		jet_flame = Node3D.new()
		B.cone(jet_flame, 0.12, 0.7, Color("fb923c"), Vector3(0.14, 0.7, 0.5), Vector3(PI, 0, 0), 6)
		B.cone(jet_flame, 0.12, 0.7, Color("fb923c"), Vector3(-0.14, 0.7, 0.5), Vector3(PI, 0, 0), 6)
		jet_flame.visible = false
		jet_node.add_child(jet_flame)
		model.add_child(jet_node)
	if jet_node != null:
		jet_node.visible = on

func set_chute(on: bool) -> void:
	chute = on and alive
	if not chute:
		glide = false
	if chute and chute_node == null:
		chute_node = Node3D.new()
		var B := CharacterBuilder
		var cols := [Color("ef4444"), Color("f8fafc"), Color("3b82f6")]
		var top := B.sphere(chute_node, 1.9, cols[randi() % 3], Vector3(0, 4.2, 0), Vector3(1.0, 0.55, 1.0))
		B.box(chute_node, Vector3(0.03, 3.0, 0.03), Color("e5e7eb"), Vector3(0.4, 2.2, 0.2), Vector3(0, 0, 0.3))
		B.box(chute_node, Vector3(0.03, 3.0, 0.03), Color("e5e7eb"), Vector3(-0.4, 2.2, 0.2), Vector3(0, 0, -0.3))
		B.box(chute_node, Vector3(0.03, 3.0, 0.03), Color("e5e7eb"), Vector3(0.4, 2.2, -0.2), Vector3(0, 0, 0.3))
		B.box(chute_node, Vector3(0.03, 3.0, 0.03), Color("e5e7eb"), Vector3(-0.4, 2.2, -0.2), Vector3(0, 0, -0.3))
		add_child(chute_node)
	if chute_node != null:
		chute_node.visible = chute

func try_fire(origin: Vector3, dir: Vector3) -> bool:
	if not alive or cooldown > 0.0 or reload_left > 0.0:
		return false
	if arena.has_method("weapons_blocked") and arena.weapons_blocked(self):
		return false
	if ammo <= 0:
		start_reload()
		return false
	var w := weapon()
	ammo -= 1
	cooldown = 1.0 / w.rate
	arena.shoot(self, w, origin, dir)
	if ammo <= 0:
		start_reload()
	return true

func start_reload() -> void:
	if reload_left <= 0.0 and ammo < weapon().mag:
		reload_left = weapon().reload

func take_damage(amount: float, attacker: Fighter, head := false, slow := false) -> void:
	if not alive or invul_t > 0.0:
		return
	if arena.paint and attacker != null:
		tags += 1
		since_hit = 0.0
		arena.on_damage(self, attacker, 0.0, head)
		if tags >= 3:
			tags = 0
			hp = 0.0
			die(attacker)
		return
	hp -= amount
	since_hit = 0.0
	if slow:
		slow_t = 2.0
	arena.on_damage(self, attacker, amount, head)
	if hp <= 0.0:
		die(attacker)

func die(killer: Fighter) -> void:
	alive = false
	deaths += 1
	respawn_t = 3.0
	if killer and killer != self:
		killer.kills += 1
	col.set_deferred("disabled", true)
	var tw := create_tween()
	tw.tween_property(model, "rotation:x", -PI / 2, 0.4)
	arena.on_kill(self, killer)

func revive(pos: Vector3) -> void:
	alive = true
	hp = max_hp
	global_position = pos
	velocity = Vector3.ZERO
	col.set_deferred("disabled", false)
	model.rotation = Vector3.ZERO
	invul_t = 2.0
	since_hit = 99.0
