class_name Places
extends RefCounted
# Magazine, sala de sport, cartiere de case, padurea dragonilor, custi.

const KINDS := {
	"lidl": {"name": "LIDL", "col": Color("1d4ed8"), "acc": Color("facc15")},
	"kaufland": {"name": "KAUFLAND", "col": Color("dc2626"), "acc": Color("f8fafc")},
	"dedeman": {"name": "DEDEMAN", "col": Color("f97316"), "acc": Color("111827")},
	"gym": {"name": "SALĂ DE SPORT", "col": Color("111827"), "acc": Color("22d3ee")},
	"petshop": {"name": "MAGAZIN DE ANIMALE", "col": Color("16a34a"), "acc": Color("fde047")},
}
const DRAGON := Vector2i(0, -1)
const FOREST_HALF := 50.0

static func furnish_store(w, body: StaticBody3D, kind: String) -> void:
	var B := CharacterBuilder
	var k: Dictionary = KINDS[kind]
	var col: Color = k.col
	var acc: Color = k.acc
	# firma mare deasupra intrarii
	B.box(body, Vector3(11.0, 1.5, 0.25), col, Vector3(0, 4.45, 5.15))
	B.box(body, Vector3(11.2, 0.15, 0.3), acc, Vector3(0, 3.65, 5.15))
	var l := Label3D.new()
	l.text = k.name
	l.font_size = 150
	l.pixel_size = 0.012
	l.outline_size = 24
	l.modulate = acc
	l.position = Vector3(0, 4.45, 5.32)
	body.add_child(l)
	var l2 := Label3D.new()
	l2.text = k.name
	l2.font_size = 80
	l2.pixel_size = 0.01
	l2.outline_size = 12
	l2.modulate = acc
	l2.position = Vector3(0, 2.0, -4.6)
	body.add_child(l2)
	match kind:
		"gym":
			_furnish_gym(w, body, acc)
		"petshop":
			_furnish_shelves(w, body, col, acc, true)
		_:
			_furnish_shelves(w, body, col, acc, false)

static func _furnish_shelves(w, body: StaticBody3D, col: Color, acc: Color, pets: bool) -> void:
	var B := CharacterBuilder
	var prods := [Color("ef4444"), Color("facc15"), Color("22c55e"), Color("3b82f6"), Color("f97316"), Color("a855f7"), Color("f8fafc")]
	for rz in [-3.7, -1.7]:
		for sx in [-3.0, 3.0]:
			w._wbox(body, Vector3(4.4, 1.7, 0.6), Vector3(sx, 0.95, rz), Color("94a3b8"))
			for i in 8:
				var c: Color = prods[(i + int(rz * 3 + sx)) % prods.size()]
				B.box(body, Vector3(0.38, 0.4, 0.4), c, Vector3(sx - 1.9 + i * 0.54, 1.0 + (i % 2) * 0.55, rz + 0.1))
	# casa de marcat
	w._wbox(body, Vector3(3.0, 1.0, 0.8), Vector3(3.8, 0.55, 2.2), col)
	B.box(body, Vector3(0.5, 0.4, 0.4), Color("0f172a"), Vector3(4.6, 1.25, 2.2))
	B.box(body, Vector3(3.0, 0.06, 0.8), acc, Vector3(3.8, 1.07, 2.2))
	# cosuri
	for bx in [-4.6, -3.9]:
		w._wbox(body, Vector3(0.6, 0.6, 0.5), Vector3(bx, 0.35, 3.8), Color("dc2626"), false)
	if pets:
		B.box(body, Vector3(1.6, 0.6, 1.0), Color("f8fafc"), Vector3(-4.2, 0.3, 1.6))
		B.sphere(body, 0.35, Color("f59e0b"), Vector3(-4.2, 0.85, 1.6))

static func _furnish_gym(w, body: StaticBody3D, acc: Color) -> void:
	var B := CharacterBuilder
	# oglinda pe peretele din spate
	B.box(body, Vector3(9.0, 2.0, 0.06), Color("bae6fd"), Vector3(0, 1.8, -4.75))
	# benzi de alergare
	for sx in [-4.0, -1.8]:
		w._wbox(body, Vector3(0.9, 0.25, 1.9), Vector3(sx, 0.25, -2.6), Color("1f2937"))
		B.box(body, Vector3(0.9, 0.05, 1.7), Color("374151"), Vector3(sx, 0.4, -2.6))
		B.box(body, Vector3(0.1, 1.1, 0.1), Color("9ca3af"), Vector3(sx - 0.4, 1.0, -3.4))
		B.box(body, Vector3(0.1, 1.1, 0.1), Color("9ca3af"), Vector3(sx + 0.4, 1.0, -3.4))
		B.box(body, Vector3(0.9, 0.3, 0.15), acc, Vector3(sx, 1.5, -3.4), Vector3.ZERO, true)
	# banca cu haltera
	w._wbox(body, Vector3(0.7, 0.4, 2.0), Vector3(2.0, 0.3, -2.0), Color("1f2937"))
	w._wbox(body, Vector3(2.2, 0.08, 0.1), Vector3(2.0, 1.4, -1.2), Color("9ca3af"), false)
	for ex in [-1.0, 1.0]:
		B.cyl(body, 0.35, 0.12, Color("111827"), Vector3(2.0 + ex, 1.4, -1.2), Vector3(0, 0, PI / 2))
	# rastel cu gantere
	w._wbox(body, Vector3(3.0, 0.9, 0.5), Vector3(4.0, 0.5, -4.2), Color("374151"))
	for i in 6:
		B.sphere(body, 0.17, acc if i % 2 == 0 else Color("ef4444"), Vector3(2.9 + i * 0.4, 1.12, -4.2))
	# saltea
	B.box(body, Vector3(3.4, 0.12, 2.0), Color("2563eb"), Vector3(-3.5, 0.08, 2.0))
	B.box(body, Vector3(3.4, 0.12, 0.3), acc, Vector3(-3.5, 0.15, 1.1))

# ---------- inregistrare si detectie ----------
static func store_at(w, p: Vector3) -> Dictionary:
	if p.y > 4.0:
		return {}
	for s in w.stores:
		if not is_instance_valid(s.node):
			continue
		var c: Vector2 = s.c
		var loc := Vector3(p.x - c.x, 0, p.z - c.y).rotated(Vector3.UP, -s.yaw)
		if absf(loc.x) < 6.0 and absf(loc.z) < 5.0:
			return s
	return {}

static func build_store(w, c: Vector2, yaw: float, kind: String) -> void:
	w._build_enterable(c, 1, yaw, kind)

# ---------- cartier de case ----------
static func gen_houses(w, node: Node3D, org: Vector2, crng: RandomNumberGenerator) -> void:
	var xs := [-46.0, -20.0, 20.0, 46.0]
	for px in xs:
		for pz in xs:
			if crng.randf() > 0.62:
				continue
			var lc := Vector2(px, pz)
			var c := org + lc
			var yaw := PI if pz > 0 else 0.0
			var yard := StaticBody3D.new()
			yard.collision_layer = Game.L_WORLD
			yard.position = Vector3(c.x, 0, c.y)
			node.add_child(yard)
			var Y := 11.0
			var lawn := CharacterBuilder.box(node, Vector3(Y * 2, 0.05, Y * 2), Color("3f9b4a"), Vector3(c.x, 0.03, c.y))
			lawn.material_override = CharacterBuilder.mat(Color("3f9b4a"))
			var fc := Color("f8fafc")
			var gate_z := -signf(pz)
			# gard: lateral + spate + fata cu poarta
			w._wbox(yard, Vector3(0.12, 1.1, Y * 2), Vector3(-Y, 0.55, 0), fc)
			w._wbox(yard, Vector3(0.12, 1.1, Y * 2), Vector3(Y, 0.55, 0), fc)
			var back_z := Y * signf(pz)  # partea opusa drumului
			w._wbox(yard, Vector3(Y * 2, 1.1, 0.12), Vector3(0, 0.55, back_z), fc)
			var front_z := Y * gate_z
			var gw := 1.6
			var seg := (Y * 2 - gw * 2) / 2.0
			w._wbox(yard, Vector3(seg, 1.1, 0.12), Vector3(-(gw + seg / 2), 0.55, front_z), fc)
			w._wbox(yard, Vector3(seg, 1.1, 0.12), Vector3(gw + seg / 2, 0.55, front_z), fc)
			# casa
			var saved: Node3D = w.prop_parent
			w.prop_parent = node
			w._build_enterable(c, 1, yaw)
			# flori si copac in curte
			var tpos := Vector3(c.x + 7.5, 0, c.y + 7.0 * signf(pz))
			if Zones.model(node, "res://assets/nature/tree-large.glb", tpos, 9.0, crng.randf() * TAU, true, 0.4) == null:
				CharacterBuilder.cyl(node, 0.25, 2.0, Color("78350f"), tpos + Vector3(0, 1.0, 0))
				CharacterBuilder.sphere(node, 1.4, Color("15803d"), tpos + Vector3(0, 2.8, 0))
			Zones.model(node, "res://assets/nature/tree-small.glb", Vector3(c.x - 7.5, 0, c.y + 6.0 * signf(pz)), 8.0, crng.randf() * TAU, true, 0.4)
			for sx in [-2.6, 2.6]:
				Zones.model(node, "res://assets/nature/planter.glb", Vector3(c.x + sx, 0, c.y + gate_z * 9.5), 5.0)
			CharacterBuilder.box(node, Vector3(1.0, 0.1, 6.0), Color("d6d3d1"), Vector3(c.x, 0.07, c.y + gate_z * 8.0))
			w.prop_parent = saved

# ---------- padurea dragonilor ----------
static func gen_dragon_forest(w, node: Node3D) -> void:
	var org := Vector2(DRAGON.x * 140.0, DRAGON.y * 140.0)
	var saved: Node3D = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(org - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("14301b"), false)
	var H := FOREST_HALF
	var wall := StaticBody3D.new()
	wall.collision_layer = Game.L_WORLD
	wall.position = Vector3(org.x, 0, org.y)
	node.add_child(wall)
	var stone := Color("44403c")
	var gate_w := 4.0
	var side := H - gate_w
	w._wbox(wall, Vector3(2.0, 9.0, H * 2), Vector3(-H, 4.5, 0), stone)
	w._wbox(wall, Vector3(2.0, 9.0, H * 2), Vector3(H, 4.5, 0), stone)
	w._wbox(wall, Vector3(H * 2, 9.0, 2.0), Vector3(0, 4.5, -H), stone)
	w._wbox(wall, Vector3(side, 9.0, 2.0), Vector3(-(gate_w + side / 2), 4.5, H), stone)
	w._wbox(wall, Vector3(side, 9.0, 2.0), Vector3(gate_w + side / 2, 4.5, H), stone)
	w._wbox(wall, Vector3(gate_w * 2, 3.0, 2.0), Vector3(0, 7.5, H), stone)
	# poarta magica: doar jucatorul trece (strat 4 e blocat doar pentru dragoni)
	var gate := StaticBody3D.new()
	gate.collision_layer = 4
	gate.collision_mask = 0
	gate.position = Vector3(org.x, 3.0, org.y + H)
	var gcs := CollisionShape3D.new()
	var gbs := BoxShape3D.new()
	gbs.size = Vector3(gate_w * 2, 6.0, 2.5)
	gcs.shape = gbs
	gate.add_child(gcs)
	var gm := MeshInstance3D.new()
	var gbm := BoxMesh.new()
	gbm.size = Vector3(gate_w * 2, 6.0, 0.3)
	gm.mesh = gbm
	var mm := StandardMaterial3D.new()
	mm.albedo_color = Color(0.6, 0.2, 1.0, 0.35)
	mm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mm.emission_enabled = true
	mm.emission = Color("a855f7")
	mm.emission_energy_multiplier = 1.5
	gm.material_override = mm
	gate.add_child(gm)
	node.add_child(gate)
	var sign := Label3D.new()
	sign.text = "PĂDUREA DRAGONILOR\nDoar tu poți intra!"
	sign.font_size = 120
	sign.pixel_size = 0.012
	sign.outline_size = 20
	sign.modulate = Color("fb923c")
	sign.position = Vector3(org.x, 7.5, org.y + H + 1.3)
	node.add_child(sign)
	# copaci intunecati si pietre
	var r := RandomNumberGenerator.new()
	r.seed = 4242
	for i in 55:
		var lc := Vector2(r.randf_range(-H + 4, H - 4), r.randf_range(-H + 4, H - 14))
		if absf(lc.x) < 6.0 and lc.y > H - 30.0:
			continue
		var pos := Vector3(org.x + lc.x, 0, org.y + lc.y)
		var tr := StaticBody3D.new()
		tr.collision_layer = Game.L_WORLD
		tr.position = pos
		node.add_child(tr)
		var th := r.randf_range(5.0, 9.0)
		w._wbox(tr, Vector3(0.7, th, 0.7), Vector3(0, th / 2, 0), Color("3f2a1d"))
		CharacterBuilder.cone(tr, 2.2, th * 0.8, Color("14532d").darkened(r.randf() * 0.3), Vector3(0, th * 0.9, 0))
		tr.set_meta("harvest", {"kind": "wood", "hp": 5, "qty": 6})
	for i in 14:
		var lc2 := Vector2(r.randf_range(-H + 4, H - 4), r.randf_range(-H + 4, H - 14))
		var rk := StaticBody3D.new()
		rk.collision_layer = Game.L_WORLD
		rk.position = Vector3(org.x + lc2.x, 0, org.y + lc2.y)
		node.add_child(rk)
		w._wbox(rk, Vector3(2.2, 1.6, 2.0), Vector3(0, 0.8, 0), Color("57534e"))
		rk.set_meta("harvest", {"kind": "stone", "hp": 4, "qty": 4})
	# dragonii
	for i in 5:
		var cr := Creature.new()
		cr.kind = "dragon"
		cr.arena = w
		cr.home = Vector3(org.x, 0, org.y)
		node.add_child(cr)
		cr.global_position = Vector3(org.x + r.randf_range(-35, 35), 0.3, org.y + r.randf_range(-35, 10))
	w.prop_parent = saved

# ---------- custi si animale ----------
static func make_cage(w, pos: Vector3, yaw: float, kind: String) -> Node3D:
	var cage := StaticBody3D.new()
	cage.collision_layer = Game.L_WORLD
	cage.position = pos
	cage.rotation.y = yaw
	cage.add_to_group("cage")
	var S := 3.0
	var bar := Color("9ca3af")
	# podea si acoperis
	w._wbox(cage, Vector3(S, 0.12, S), Vector3(0, 0.06, 0), Color("78716c"), false)
	w._wbox(cage, Vector3(S, 0.1, S), Vector3(0, 2.2, 0), Color("52525b"), false)
	# 4 laturi cu bare (coliziune pe tot peretele)
	for side in 4:
		var rot := side * PI / 2.0
		var off := Vector3(0, 0, S / 2).rotated(Vector3.UP, rot)
		var wallbody := cage
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(S, 2.2, 0.12) if side % 2 == 0 else Vector3(0.12, 2.2, S)
		cs.shape = bs
		cs.position = Vector3(off.x, 1.1, off.z)
		wallbody.add_child(cs)
		for i in 9:
			var t := -S / 2 + 0.17 + i * (S - 0.34) / 8.0
			var bp := Vector3(t, 1.1, S / 2).rotated(Vector3.UP, rot)
			CharacterBuilder.box(cage, Vector3(0.06, 2.2, 0.06), bar, bp)
		var hb := Vector3(0, 1.1, S / 2).rotated(Vector3.UP, rot)
		CharacterBuilder.box(cage, Vector3(S, 0.08, 0.08) if side % 2 == 0 else Vector3(0.08, 0.08, S), bar, Vector3(hb.x, 0.5, hb.z))
	w.add_child(cage)
	if kind != "":
		var pt := Pet.new()
		pt.kind = kind
		pt.arena = w
		pt.stay = true
		pt.roam = 0.9
		w.add_child(pt)
		pt.global_position = pos + Vector3(0, 0.1, 0)
		pt.home = pt.global_position
		cage.set_meta("pet", pt)
	return cage
