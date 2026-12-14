class_name Creature
extends CharacterBody3D
# Animale si pesti: pot fi vanati. Rechinii ataca jucatorul in apa.

const DEFS := {
	"fish": {"hp": 15.0, "speed": 2.4, "drop": "fish", "qty": 1, "aquatic": true, "size": Vector3(0.7, 0.5, 1.2)},
	"shark": {"hp": 120.0, "speed": 4.2, "drop": "shark_meat", "qty": 3, "aquatic": true, "hostile": true, "size": Vector3(1.2, 1.0, 3.2)},
	"deer": {"hp": 60.0, "speed": 6.5, "drop": "meat", "qty": 3, "size": Vector3(0.7, 1.7, 1.5)},
	"boar": {"hp": 80.0, "speed": 5.0, "drop": "meat", "qty": 3, "size": Vector3(0.8, 1.0, 1.3)},
	"raptor": {"hp": 110.0, "speed": 8.5, "drop": "dino_meat", "qty": 4, "dino": true, "bite": 12.0, "size": Vector3(0.9, 1.5, 2.2)},
	"trex": {"hp": 450.0, "speed": 6.5, "drop": "dino_meat", "qty": 12, "dino": true, "bite": 32.0, "size": Vector3(1.6, 3.4, 4.2)},
	"dragon": {"hp": 320.0, "speed": 5.5, "drop": "dragon_meat", "qty": 10, "dragon": true, "bite": 30.0, "size": Vector3(2.2, 2.6, 4.2)},
	"zombie": {"hp": 60.0, "speed": 2.6, "drop": "", "qty": 0, "zombie": true, "bite": 8.0, "size": Vector3(0.6, 1.8, 0.6)},
	"rabbit": {"hp": 20.0, "speed": 7.0, "drop": "meat", "qty": 1, "size": Vector3(0.4, 0.5, 0.6)},
}

var arena
var kind := "boar"
var def: Dictionary
var hp := 40.0
var alive := true
var target := Vector3.ZERO
var think_t := 0.0
var bite_t := 0.0
var angry_t := 0.0
var aquatic := false
var tail: Node3D
var _t := 0.0
var home := Vector3.ZERO
var fire_t := 2.0

func _ready() -> void:
	def = DEFS[kind]
	hp = def.hp
	aquatic = def.get("aquatic", false)
	add_to_group("creature")
	collision_layer = Game.L_BODY
	collision_mask = 0 if aquatic else (Game.L_WORLD | 4 if def.get("dragon", false) else Game.L_WORLD)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = def.size
	cs.shape = bs
	cs.position.y = 0.0 if aquatic else def.size.y / 2.0
	add_child(cs)
	_build()
	_t = randf() * 6.0

const KGLB := {"deer": ["deer", 1.7], "boar": ["hog", 1.3], "rabbit": ["bunny", 0.6], "fish": ["fish", 0.9]}
const NEWSKIN := {"deer": ["Deer", 1.7], "boar": ["Bull", 1.4], "rabbit": ["Fox", 0.55]}
var kanim: AnimationPlayer
var kcur := ""

func _build_kenney() -> bool:
	if kind == "zombie":
		var ps0 = load("res://assets/characters/%s.gltf" % ("Zombie_Male" if randf() < 0.5 else "Zombie_Female"))
		if ps0 == null:
			return false
		var zn: Node3D = ps0.instantiate()
		zn.scale = Vector3.ONE * (1.8 / CharacterBuilder.model_height(zn))
		zn.rotation.y = PI
		add_child(zn)
		var zap := zn.find_child("AnimationPlayer", true, false)
		if zap is AnimationPlayer:
			CharacterBuilder.alias_anims(zap)
			kanim = zap
		return true
	if NEWSKIN.has(kind):
		var an: Node3D = CharacterBuilder.load_animal(NEWSKIN[kind][0], NEWSKIN[kind][1])
		if an != null:
			add_child(an)
			var ap0 := an.find_child("AnimationPlayer", true, false)
			if ap0 is AnimationPlayer:
				kanim = ap0
			return true
	if not KGLB.has(kind):
		return false
	var ps = load("res://assets/kenney/pets/animal-%s.glb" % KGLB[kind][0])
	if ps == null:
		return false
	var n: Node3D = ps.instantiate()
	n.scale = Vector3.ONE * KGLB[kind][1]
	n.rotation.y = PI
	add_child(n)
	var ap := n.find_child("AnimationPlayer", true, false)
	if ap is AnimationPlayer:
		kanim = ap
		for an in ["walk", "idle", "run"]:
			if kanim.has_animation(an):
				kanim.get_animation(an).loop_mode = Animation.LOOP_LINEAR
	return true

func _kplay() -> void:
	if kanim == null:
		return
	var want := "walk" if velocity.length() > 0.6 else "idle"
	if velocity.length() > 4.5 and kanim.has_animation("run"):
		want = "run"
	if kind == "fish":
		want = "walk" if kanim.has_animation("walk") else "idle"
	if want != kcur and kanim.has_animation(want):
		kcur = want
		kanim.play(want, 0.2)

func _build() -> void:
	if _build_kenney():
		return
	var B := CharacterBuilder
	var m := Node3D.new()
	add_child(m)
	match kind:
		"dragon":
			var dc: Color = [Color("15803d"), Color("b91c1c"), Color("6d28d9"), Color("0e7490")][randi() % 4]
			B.sphere(m, 0.9, dc, Vector3(0, 1.6, 0.2), Vector3(1.0, 0.95, 2.1))
			B.sphere(m, 0.8, dc.lightened(0.35), Vector3(0, 1.35, 0.1), Vector3(0.9, 0.6, 1.8))
			B.sphere(m, 0.42, dc, Vector3(0, 2.3, -1.6), Vector3(1, 1.3, 1.0))
			B.box(m, Vector3(0.75, 0.6, 1.1), dc, Vector3(0, 2.75, -2.2))
			B.box(m, Vector3(0.6, 0.12, 0.8), Color("ef4444"), Vector3(0, 2.5, -2.3), Vector3.ZERO, true)
			B.sphere(m, 0.09, Color("fde047"), Vector3(0.3, 2.95, -2.0))
			B.sphere(m, 0.09, Color("fde047"), Vector3(-0.3, 2.95, -2.0))
			B.cone(m, 0.12, 0.6, Color("fef3c7"), Vector3(0.28, 3.25, -1.8), Vector3(-0.4, 0, 0), 6)
			B.cone(m, 0.12, 0.6, Color("fef3c7"), Vector3(-0.28, 3.25, -1.8), Vector3(-0.4, 0, 0), 6)
			B.box(m, Vector3(3.0, 0.08, 1.8), dc.darkened(0.25), Vector3(1.9, 2.4, 0.2), Vector3(0, 0, 0.45))
			B.box(m, Vector3(3.0, 0.08, 1.8), dc.darkened(0.25), Vector3(-1.9, 2.4, 0.2), Vector3(0, 0, -0.45))
			for lx in [-0.7, 0.7]:
				for lz in [-0.9, 1.1]:
					B.box(m, Vector3(0.45, 1.1, 0.5), dc.darkened(0.15), Vector3(lx, 0.55, lz))
			tail = Node3D.new()
			tail.position = Vector3(0, 1.5, 1.9)
			m.add_child(tail)
			B.cone(tail, 0.5, 3.0, dc, Vector3(0, 0, 1.4), Vector3(PI / 2, 0, 0), 8)
		"fish":
			var cols := ["f97316", "3b82f6", "facc15", "ef4444", "22c55e"]
			var c := Color(cols[randi() % cols.size()])
			B.sphere(m, 0.3, c, Vector3.ZERO, Vector3(0.6, 0.9, 1.8))
			tail = Node3D.new()
			tail.position = Vector3(0, 0, 0.5)
			m.add_child(tail)
			B.cone(tail, 0.2, 0.4, c.darkened(0.2), Vector3(0, 0, 0.15), Vector3(PI / 2, 0, 0), 4)
			B.sphere(m, 0.05, Color.BLACK, Vector3(0.12, 0.05, -0.4))
			B.sphere(m, 0.05, Color.BLACK, Vector3(-0.12, 0.05, -0.4))
		"shark":
			B.sphere(m, 0.5, Color("64748b"), Vector3.ZERO, Vector3(1.0, 0.9, 3.2))
			B.sphere(m, 0.45, Color("e2e8f0"), Vector3(0, -0.15, -0.1), Vector3(0.9, 0.55, 2.9))
			B.cone(m, 0.25, 0.75, Color("475569"), Vector3(0, 0.6, 0.1), Vector3(0.25, 0, 0), 4)
			tail = Node3D.new()
			tail.position = Vector3(0, 0, 1.5)
			m.add_child(tail)
			B.cone(tail, 0.35, 0.9, Color("475569"), Vector3(0, 0.25, 0.4), Vector3(PI / 2 + 0.5, 0, 0), 4)
			B.cone(tail, 0.25, 0.7, Color("475569"), Vector3(0, -0.2, 0.35), Vector3(PI / 2 - 0.5, 0, 0), 4)
			for s in [-1, 1]:
				B.box(m, Vector3(0.7, 0.05, 0.35), Color("475569"), Vector3(0.5 * s, -0.25, -0.4), Vector3(0, 0, 0.4 * s))
				B.sphere(m, 0.07, Color.BLACK, Vector3(0.42 * s, 0.1, -1.1))
		"deer":
			var c2 := Color("a16c3a")
			B.box(m, Vector3(0.55, 0.6, 1.3), c2, Vector3(0, 1.0, 0))
			for x in [-0.2, 0.2]:
				for z in [-0.5, 0.5]:
					B.box(m, Vector3(0.12, 0.8, 0.12), c2.darkened(0.2), Vector3(x, 0.4, z))
			B.box(m, Vector3(0.2, 0.7, 0.2), c2, Vector3(0, 1.5, -0.6), Vector3(-0.4, 0, 0))
			B.box(m, Vector3(0.22, 0.22, 0.4), c2, Vector3(0, 1.85, -0.85))
			B.box(m, Vector3(0.05, 0.4, 0.05), Color("e7d9b8"), Vector3(0.1, 2.15, -0.75))
			B.box(m, Vector3(0.05, 0.4, 0.05), Color("e7d9b8"), Vector3(-0.1, 2.15, -0.75))
			B.box(m, Vector3(0.18, 0.18, 0.1), Color("f5f5f4"), Vector3(0, 1.0, 0.7))
		"boar":
			var c3 := Color("5b4636")
			B.box(m, Vector3(0.7, 0.65, 1.1), c3, Vector3(0, 0.7, 0))
			for x in [-0.25, 0.25]:
				for z in [-0.4, 0.4]:
					B.box(m, Vector3(0.14, 0.4, 0.14), c3.darkened(0.3), Vector3(x, 0.2, z))
			B.box(m, Vector3(0.45, 0.45, 0.45), c3, Vector3(0, 0.75, -0.7))
			B.box(m, Vector3(0.28, 0.2, 0.2), Color("f9a8d4"), Vector3(0, 0.65, -1.0))
			B.box(m, Vector3(0.04, 0.15, 0.04), Color("f5f5f4"), Vector3(0.12, 0.6, -1.05))
			B.box(m, Vector3(0.04, 0.15, 0.04), Color("f5f5f4"), Vector3(-0.12, 0.6, -1.05))
		"raptor":
			var cr := Color("4d7c0f")
			B.sphere(m, 0.5, cr, Vector3(0, 1.0, 0), Vector3(0.8, 0.9, 1.6))
			B.box(m, Vector3(0.18, 0.9, 0.2), cr.darkened(0.25), Vector3(0.22, 0.45, 0.2))
			B.box(m, Vector3(0.18, 0.9, 0.2), cr.darkened(0.25), Vector3(-0.22, 0.45, 0.2))
			B.box(m, Vector3(0.3, 0.8, 0.3), cr, Vector3(0, 1.45, -0.7), Vector3(-0.5, 0, 0))
			B.box(m, Vector3(0.32, 0.3, 0.7), cr, Vector3(0, 1.85, -1.0))
			B.box(m, Vector3(0.3, 0.06, 0.5), Color("f5f5f4"), Vector3(0, 1.7, -1.05))
			B.sphere(m, 0.07, Color("fde047"), Vector3(0.15, 1.95, -0.9))
			B.sphere(m, 0.07, Color("fde047"), Vector3(-0.15, 1.95, -0.9))
			B.box(m, Vector3(0.1, 0.3, 0.1), Color("f5f5f4"), Vector3(0.17, 0.95, -0.5), Vector3(-0.6, 0, 0))
			B.box(m, Vector3(0.1, 0.3, 0.1), Color("f5f5f4"), Vector3(-0.17, 0.95, -0.5), Vector3(-0.6, 0, 0))
			tail = Node3D.new()
			tail.position = Vector3(0, 1.0, 0.7)
			m.add_child(tail)
			B.cone(tail, 0.25, 1.4, cr.darkened(0.1), Vector3(0, 0, 0.7), Vector3(PI / 2, 0, 0), 5)
		"trex":
			var ct := Color("7c5a2a")
			B.sphere(m, 1.0, ct, Vector3(0, 2.1, 0), Vector3(0.9, 1.0, 1.6))
			B.box(m, Vector3(0.5, 1.8, 0.5), ct.darkened(0.25), Vector3(0.55, 0.9, 0.3))
			B.box(m, Vector3(0.5, 1.8, 0.5), ct.darkened(0.25), Vector3(-0.55, 0.9, 0.3))
			B.box(m, Vector3(0.7, 1.4, 0.7), ct, Vector3(0, 3.0, -1.2), Vector3(-0.5, 0, 0))
			B.box(m, Vector3(0.9, 0.8, 1.4), ct, Vector3(0, 3.5, -1.9))
			B.box(m, Vector3(0.8, 0.12, 1.2), Color("f5f5f4"), Vector3(0, 3.2, -1.95))
			B.sphere(m, 0.12, Color("fde047"), Vector3(0.38, 3.85, -1.6))
			B.sphere(m, 0.12, Color("fde047"), Vector3(-0.38, 3.85, -1.6))
			B.box(m, Vector3(0.15, 0.5, 0.15), ct.darkened(0.3), Vector3(0.45, 2.5, -1.2))
			B.box(m, Vector3(0.15, 0.5, 0.15), ct.darkened(0.3), Vector3(-0.45, 2.5, -1.2))
			tail = Node3D.new()
			tail.position = Vector3(0, 2.0, 1.3)
			m.add_child(tail)
			B.cone(tail, 0.6, 3.0, ct.darkened(0.1), Vector3(0, 0, 1.5), Vector3(PI / 2, 0, 0), 5)
		"rabbit":
			var c4 := Color("d6d3d1")
			B.sphere(m, 0.22, c4, Vector3(0, 0.25, 0), Vector3(1, 0.9, 1.3))
			B.sphere(m, 0.14, c4, Vector3(0, 0.38, -0.25))
			B.box(m, Vector3(0.05, 0.25, 0.04), c4, Vector3(0.05, 0.65, -0.25))
			B.box(m, Vector3(0.05, 0.25, 0.04), c4, Vector3(-0.05, 0.65, -0.25))
			B.sphere(m, 0.06, Color.WHITE, Vector3(0, 0.3, 0.3))

func _new_target() -> void:
	if def.get("dragon", false):
		target = home + Vector3(randf_range(-38, 38), 0, randf_range(-38, 30))
		return
	if aquatic:
		target = arena.random_water_point()
	else:
		target = arena.random_land_point_near(global_position, 14.0)

func _physics_process(delta: float) -> void:
	if not alive:
		return
	_t += delta
	angry_t = maxf(0.0, angry_t - delta)
	bite_t = maxf(0.0, bite_t - delta)
	think_t -= delta
	var pl: Player = arena.player
	var spd: float = def.speed
	var pd := global_position.distance_to(pl.global_position) if pl.alive else 999.0
	var chase := false
	if def.get("hostile", false) and pl.alive and pl.in_water and pd < 28.0:
		target = pl.global_position + Vector3(0, 0.6, 0)
		chase = true
	elif def.get("dragon", false) and pl.alive and pd < 50.0 and absf(pl.global_position.x - home.x) < 49.0 and absf(pl.global_position.z - home.z) < 49.0:
		target = pl.global_position
		chase = true
		fire_t -= delta
		if fire_t <= 0.0 and pd > 6.0 and pd < 42.0:
			fire_t = randf_range(1.6, 3.0)
			var fb := Fireball.new()
			fb.arena = arena
			var fwd := -global_basis.z
			arena.add_child(fb)
			fb.global_position = global_position + Vector3(0, 2.6, 0) + fwd * 2.4
			var aim: Vector3 = pl.global_position + Vector3(0, 1.0, 0) - fb.global_position
			fb.vel = aim.normalized() * 17.0
			Game.play_sfx("hit", arena, global_position)
		if pd < 6.0:
			spd *= 0.3
	elif def.get("zombie", false) and pl.alive and pd < 45.0:
		target = pl.global_position
		chase = true
		if pl.driving:
			spd *= 0.6
	elif def.get("dino", false) and pl.alive and pd < 70.0:
		target = pl.global_position
		chase = true
		spd *= 1.0
	elif kind == "boar" and angry_t > 0.0 and pl.alive:
		target = pl.global_position
		chase = true
		spd *= 1.15
	elif not def.get("hostile", false) and pd < 13.0 and kind != "fish" and angry_t <= 0.0:
		var away := global_position - pl.global_position
		away.y = 0
		target = global_position + away.normalized() * 14.0
		spd *= 1.5
		if not arena.is_land_pos(target):
			target = arena.random_land_point_near(global_position, 14.0)
	elif kind == "fish" and pd < 6.0 and pl.in_water:
		var away2 := global_position - pl.global_position
		target = global_position + away2.normalized() * 8.0
		spd *= 1.6
	elif think_t <= 0.0 or global_position.distance_to(target) < 1.2:
		think_t = randf_range(3.0, 7.0)
		_new_target()
	var to := target - global_position
	if aquatic:
		var dirv := to.normalized()
		var nxt := global_position + dirv * 1.5
		if not arena.is_water_at(nxt) and not chase:
			_new_target()
			dirv = Vector3.ZERO
		velocity = dirv * spd * (0.5 if think_t > 2.0 and not chase else 1.0)
		if global_position.y > -0.9 and velocity.y > 0.0:
			velocity.y = 0.0
		if velocity.length() > 0.1:
			var vn := velocity.normalized()
			if absf(vn.y) < 0.95:
				look_at(global_position + vn, Vector3.UP)
		move_and_slide()
		position.y = clampf(position.y, -4.4, -1.0)
		if chase and bite_t <= 0.0 and pd < 2.4:
			bite_t = 1.3
			pl.take_damage(14.0, null)
			Game.play_sfx("hit", arena, global_position)
	else:
		var flat := Vector3(to.x, 0, to.z)
		var dir := flat.normalized() if flat.length() > 0.5 else Vector3.ZERO
		var nxt2 := global_position + dir * 1.5
		if dir != Vector3.ZERO and not arena.is_land_pos(nxt2):
			dir = Vector3.ZERO
			_new_target()
		velocity.x = move_toward(velocity.x, dir.x * spd * (0.45 if think_t > 2.0 and not chase and angry_t <= 0.0 else 1.0), 30.0 * delta)
		velocity.z = move_toward(velocity.z, dir.z * spd * (0.45 if think_t > 2.0 and not chase and angry_t <= 0.0 else 1.0), 30.0 * delta)
		if not is_on_floor():
			velocity.y -= 24.0 * delta
		else:
			velocity.y = 0.0
		if dir != Vector3.ZERO:
			rotation.y = lerp_angle(rotation.y, atan2(-dir.x, -dir.z), minf(1.0, delta * 8.0))
		move_and_slide()
		if (def.get("dino", false) or def.get("dragon", false) or def.get("zombie", false)) and bite_t <= 0.0 and pl.alive and pd < 2.6 + def.size.z * 0.3:
			bite_t = 1.2
			pl.take_damage(def.bite, null)
			Game.play_sfx("hit", arena, global_position)
		if kind == "boar" and angry_t > 0.0 and bite_t <= 0.0 and pl.alive and pd < 1.9:
			bite_t = 1.2
			pl.take_damage(10.0, null)
	_kplay()
	if tail:
		tail.rotation.y = sin(_t * 8.0) * 0.5

func take_damage(amount: float, attacker, head := false, _slow := false) -> void:
	if not alive:
		return
	hp -= amount
	if kind == "boar":
		angry_t = 10.0
	arena.on_damage(self, attacker, amount, head)
	if hp <= 0.0:
		alive = false
		collision_layer = 0
		if def.drop != "":
			arena.spawn_pickup(def.drop, def.qty, global_position)
		elif "coins" in arena and attacker == arena.player:
			arena.coins += 3
		if attacker == arena.player:
			arena.stat("kill_" + kind)
			if def.get("dino", false):
				arena.stat("dino")
		var tw := create_tween()
		tw.tween_property(self, "scale", Vector3(0.01, 0.01, 0.01), 0.35)
		tw.tween_callback(queue_free)
