class_name Zones
extends RefCounted
# Zone speciale din lumea deschisa, facute din pachetele de modele:
# circuit de karting (Racing Kit), parc de energie (City Industrial), baza militara (Toon Shooter).

const KART := Vector2i(-2, 0)
const ENERGY := Vector2i(1, 1)
const BASE := Vector2i(-1, -1)
const SNOW := Vector2i(1, -2)
const FARM := Vector2i(0, 1)
const KR := 24.0   # raza curbelor circuitului
const KL := 35.0   # jumatate din lungimea liniei drepte
const KW := 11.0   # latimea pistei
const KARTS := ["kart-oobi", "kart-oodi", "kart-ooli", "kart-oopi", "kart-oozi"]

static func org_of(c: Vector2i) -> Vector3:
	return Vector3(c.x * 140.0, 0.0, c.y * 140.0)

static func _aabb(n: Node, xf: Transform3D, acc: Array) -> void:
	var t := xf
	if n is Node3D:
		t = xf * (n as Node3D).transform
	if n is MeshInstance3D and n.mesh != null:
		var a: AABB = t * n.mesh.get_aabb()
		if acc.is_empty():
			acc.append(a)
		else:
			acc[0] = acc[0].merge(a)
	for c in n.get_children():
		_aabb(c, t, acc)

# Pune un model cu baza pe sol, centrat in pos. Optional cu coliziune (cutie).
static func model(parent: Node3D, path: String, pos: Vector3, scl: float, yaw := 0.0, collide := false, shrink := 1.0) -> Node3D:
	if not ResourceLoader.exists(path):
		return null
	var ps = load(path)
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	var acc := []
	_aabb(n, Transform3D(), acc)
	if scl < 0.0 and not acc.is_empty():
		var fa: AABB = acc[0]
		scl = -scl / maxf(fa.size.x, maxf(fa.size.y, fa.size.z))
	elif scl < 0.0:
		scl = 1.0
	var holder := Node3D.new()
	parent.add_child(holder)
	holder.position = pos
	holder.rotation.y = yaw
	n.scale = Vector3.ONE * scl
	holder.add_child(n)
	if not acc.is_empty():
		var a: AABB = acc[0]
		var c := a.get_center()
		n.position = -Vector3(c.x, a.position.y, c.z) * scl
		if collide:
			var sb := StaticBody3D.new()
			sb.collision_layer = Game.L_WORLD
			var cs := CollisionShape3D.new()
			var bs := BoxShape3D.new()
			bs.size = Vector3(a.size.x * shrink, a.size.y, a.size.z * shrink) * scl
			cs.shape = bs
			cs.position = Vector3(0, a.size.y * scl / 2.0, 0)
			sb.add_child(cs)
			holder.add_child(sb)
			holder.set_meta("body", sb)
	return holder

static func label(parent: Node3D, text: String, pos: Vector3, size := 120, col := Color.WHITE) -> Label3D:
	var l := Label3D.new()
	l.text = text
	l.font_size = size
	l.pixel_size = 0.03
	l.outline_size = 18
	l.modulate = col
	l.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	l.position = pos
	parent.add_child(l)
	return l

static func gen(w, node: Node3D, c: Vector2i) -> bool:
	match c:
		KART:
			gen_kart(w, node)
		ENERGY:
			gen_energy(w, node)
		BASE:
			gen_base(w, node)
		SNOW:
			gen_snow(w, node)
		FARM:
			gen_farm(w, node)
		_:
			return false
	return true

# ---------------- circuit de karting ----------------
static func track_pos(s: float) -> Vector3:
	var P := track_len()
	s = fposmod(s + KL, P)
	var a := 2.0 * KL
	var b := a + PI * KR
	var c := b + 2.0 * KL
	if s < a:
		return Vector3(KR, 0, KL - s)
	if s < b:
		var t := (s - a) / KR
		return Vector3(cos(t) * KR, 0, -KL - sin(t) * KR)
	if s < c:
		return Vector3(-KR, 0, -KL + (s - b))
	var t2 := PI + (s - c) / KR
	return Vector3(cos(t2) * KR, 0, KL - sin(t2) * KR)

static func track_len() -> float:
	return 4.0 * KL + 2.0 * PI * KR

static func track_s(p: Vector3) -> float:
	return fposmod(_raw_s(p) - KL, track_len())

static func _raw_s(p: Vector3) -> float:
	if absf(p.z) <= KL:
		if p.x > 0.0:
			return KL - p.z
		return 2.0 * KL + PI * KR + (p.z + KL)
	if p.z < -KL:
		var ang := atan2(-(p.z + KL), p.x)
		return 2.0 * KL + KR * clampf(ang, 0.0, PI)
	var ang2 := atan2(-(p.z - KL), p.x)
	if ang2 < 0.0:
		ang2 += TAU
	return 4.0 * KL + PI * KR + KR * clampf(ang2 - PI, 0.0, PI)

static func on_track(p: Vector3) -> bool:
	var s := track_s(p)
	return Vector2(p.x, p.z).distance_to(Vector2(track_pos(s).x, track_pos(s).z)) < KW * 0.5 + 1.5

static func gen_kart(w, node: Node3D) -> void:
	var o := org_of(KART)
	var saved = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(Vector2(o.x, o.z) - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("4d7c0f"), false)
	var B := CharacterBuilder
	var asphalt: StandardMaterial3D = w._wall_mat(Color("52525b"))
	# pista: doua drepte si doua curbe
	for sx in [-1.0, 1.0]:
		B.box(node, Vector3(KW, 0.06, 2.0 * KL + 0.4), Color("52525b"), o + Vector3(sx * KR, 0.04, 0)).material_override = asphalt
	var seg := 22
	var seg_len := PI * KR / seg + 0.5
	for side in [-1.0, 1.0]:
		for i in seg:
			var t := PI * (i + 0.5) / seg
			var cz := -KL if side < 0 else KL
			var p := Vector3(cos(t) * KR, 0.045, cz + side * sin(t) * KR)
			var mi := B.box(node, Vector3(KW, 0.06, seg_len), Color("52525b"), o + p, Vector3(0, -side * t, 0))
			mi.material_override = asphalt
	# borduri rosu-alb si parapet exterior cu coliziune
	var wall := StaticBody3D.new()
	wall.collision_layer = Game.L_WORLD
	node.add_child(wall)
	var P := track_len()
	var n := int(P / 4.0)
	for i in n:
		var s := (i + 0.5) * P / n
		var c := track_pos(s)
		var c2 := track_pos(s + 0.5)
		var dir := (c2 - c).normalized()
		var nrm := Vector3(dir.z, 0, -dir.x)
		if Vector3(c.x, 0, c.z).dot(nrm) < 0.0:
			nrm = -nrm
		var yaw := atan2(dir.x, dir.z)
		var col := Color("dc2626") if i % 2 == 0 else Color("f8fafc")
		B.box(node, Vector3(0.9, 0.1, 4.2), col, o + c - nrm * (KW * 0.5 - 0.2) + Vector3(0, 0.06, 0), Vector3(0, yaw, 0))
		B.box(node, Vector3(0.9, 0.1, 4.2), col, o + c + nrm * (KW * 0.5 - 0.2) + Vector3(0, 0.06, 0), Vector3(0, yaw, 0))
		var wp := o + c + nrm * (KW * 0.5 + 1.0)
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(0.8, 1.0, 4.3)
		cs.shape = bs
		cs.position = wp + Vector3(0, 0.5, 0)
		cs.rotation.y = yaw
		wall.add_child(cs)
		B.box(node, Vector3(0.8, 1.0, 4.3), col, wp + Vector3(0, 0.5, 0), Vector3(0, yaw, 0))
	# linia de start (in tablă de sah)
	for i in 11:
		for j in 2:
			B.box(node, Vector3(1.0, 0.07, 0.8), Color("111111") if (i + j) % 2 == 0 else Color("f8fafc"), o + Vector3(KR - 5.0 + i, 0.06, -0.4 + j * 0.8))
	var R := "res://assets/racing/"
	model(node, R + "overheadLights.glb", o + Vector3(KR, 0, 0), 9.5, PI / 2)
	for z in [-18.0, -6.0, 6.0, 18.0]:
		model(node, R + "grandStandCovered.glb", o + Vector3(KR + 13.0, 0, z), 10.0, PI / 2, true)
	for z in [-15.0, -5.0, 5.0, 15.0]:
		model(node, R + "pitsGarage.glb", o + Vector3(-KR - 12.0, 0, z), 9.0, -PI / 2, true)
	model(node, R + "tentLong.glb", o + Vector3(-KR - 12.0, 0, 28.0), 7.0, -PI / 2, true)
	model(node, R + "tent.glb", o + Vector3(0, 0, -12.0), 7.0, 0.0, true)
	model(node, R + "radarEquipment.glb", o + Vector3(6.0, 0, -18.0), 6.0, 0.0, true)
	for z in [-KL - KR - 8.0, KL + KR + 8.0]:
		model(node, R + "billboardDouble_exclusive.glb", o + Vector3(0, 0, z), 10.0, 0.0, true)
	for p2 in [Vector3(KR + 8.5, 0, -30), Vector3(KR + 8.5, 0, 30), Vector3(-KR - 8.5, 0, -30), Vector3(-KR - 8.5, 0, 30)]:
		model(node, R + "lightPostModern.glb", o + p2, 9.0)
	for p3 in [Vector3(KR + 8.0, 0, -3.0), Vector3(KR + 8.0, 0, 3.0)]:
		model(node, R + "flagCheckers.glb", o + p3, 4.0, PI / 2)
	for p4 in [Vector3(-8.0, 0, 20.0), Vector3(8.0, 0, 26.0), Vector3(-6.0, 0, -28.0), Vector3(10.0, 0, 4.0), Vector3(-10.0, 0, -4.0)]:
		model(node, R + ("treeLarge.glb" if int(p4.z) % 2 == 0 else "treeSmall.glb"), o + p4, 7.0, 0.0, true, 0.3)
	for p5 in [Vector3(-60, 0, -60), Vector3(60, 0, -60), Vector3(-60, 0, 60), Vector3(60, 0, 60)]:
		model(node, R + "bannerTowerRed.glb", o + p5, 7.0)
	label(node, w.tx("CIRCUIT DE KARTING", "KART CIRCUIT"), o + Vector3(KR + 13.0, 15.0, 0), 160, Color("fde047"))
	if not w.kart_spawned:
		w.kart_spawned = true
		for i in 4:
			var v: Car = w._make_vehicle("kart")
			v.global_position = o + Vector3(KR - 2.5 + (i % 2) * 5.0, 0.4, 5.0 + int(i / 2) * 4.5)
			v.rotation.y = 0.0
	var race := KartRace.new()
	race.w = w
	node.add_child(race)
	w.prop_parent = saved

# ---------------- parc de energie verde ----------------
const ENERGY_INFO := [
	["Turbina eoliană: vântul învârte paletele, iar generatorul face curent. O turbină mare poate alimenta peste 1.000 de case!", "Wind turbine: the wind spins the blades and a generator makes electricity."],
	["Panourile solare transformă lumina Soarelui direct în curent electric. Merg și când e înnorat, doar mai slab.", "Solar panels turn sunlight straight into electricity."],
	["Turnul de apă ține apa sus, ca să curgă cu presiune la robinete prin gravitație.", "A water tower keeps water high so gravity pushes it to the taps."],
	["Fabricile vechi ardeau cărbune și scoteau fum. Azi se pun filtre și se trece la energie curată.", "Old factories burned coal; today we add filters and switch to clean energy."],
	["Reciclarea: o doză de aluminiu reciclată economisește energie cât să meargă un televizor 3 ore!", "Recycling one aluminium can saves enough energy to run a TV for 3 hours!"],
]

static func gen_energy(w, node: Node3D) -> void:
	var o := org_of(ENERGY)
	var saved = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(Vector2(o.x, o.z) - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("65a30d"), false)
	var I := "res://assets/industrial/"
	var blades: Array = []
	for i in 5:
		var h := model(node, I + "windmill.glb", o + Vector3(-50.0 + i * 25.0, 0, -52.0), 12.0, 0.0, true, 0.25)
		if h != null:
			var b := h.find_child("blades", true, false)
			if b != null:
				blades.append(b)
	for gx in 3:
		for gz in 3:
			model(node, I + "solar-panel-landscape-group.glb", o + Vector3(-52.0 + gx * 15.0, 0, 10.0 + gz * 10.0), 8.0, 0.0, true)
	model(node, I + "water-tower.glb", o + Vector3(40.0, 0, -18.0), 9.0, 0.0, true, 0.6)
	model(node, I + "building-a.glb", o + Vector3(38.0, 0, 30.0), 9.0, PI, true)
	model(node, I + "chimney-large.glb", o + Vector3(52.0, 0, 48.0), 10.0, 0.0, true)
	model(node, I + "detail-tank-large.glb", o + Vector3(14.0, 0, 46.0), 8.0, 0.0, true)
	model(node, I + "building-k.glb", o + Vector3(14.0, 0, -22.0), 9.0, 0.0, true)
	for i in 4:
		model(node, I + ("shipping-container-a.glb" if i % 2 == 0 else "shipping-container-b.glb"), o + Vector3(56.0, 2.45 * (i / 2), 8.0 + (i % 2) * 3.0), 7.0, PI / 2, true)
	label(node, w.tx("PARCUL DE ENERGIE VERDE", "GREEN ENERGY PARK"), o + Vector3(0, 12.0, -5.0), 150, Color("86efac"))
	var spots := [Vector3(-25.0, 0, -40.0), Vector3(-37.0, 0, 3.0), Vector3(30.0, 0, -18.0), Vector3(43.0, 0, 46.0), Vector3(50.0, 0, 15.0)]
	for i in spots.size():
		var a := Area3D.new()
		a.collision_layer = 0
		a.collision_mask = Game.L_BODY
		var cs := CollisionShape3D.new()
		var sp := SphereShape3D.new()
		sp.radius = 3.5
		cs.shape = sp
		a.add_child(cs)
		node.add_child(a)
		a.global_position = o + spots[i] + Vector3(0, 1.0, 0)
		CharacterBuilder.cyl(a, 0.35, 2.6, Color("22d3ee"), Vector3(0, 0.3, 0), Vector3.ZERO).material_override = CharacterBuilder.mat(Color("22d3ee"), true)
		label(a, "ℹ " + w.tx("Informații", "Info"), Vector3(0, 2.6, 0), 70, Color("a5f3fc"))
		var idx := i
		a.body_entered.connect(func(b):
			if b == w.player:
				w.energy_visit(idx))
	var spin := Spinner.new()
	spin.blades = blades
	node.add_child(spin)
	w.prop_parent = saved


# ---------------- ferma (culturi de cules, ca la scoala de agricultura) ----------------
const CROPS := {"pumpkin": ["Pumpkin_Crop", "Dovleac", "Pumpkin", 6], "tomato": ["Tomato_Harvested", "Roșii", "Tomatoes", 4], "corn": ["Corn_Harvested", "Porumb", "Corn", 4], "carrot": ["Carrot_Crop", "Morcovi", "Carrots", 3], "watermelon": ["Watermelon_Harvested", "Pepene", "Watermelon", 7], "lettuce": ["Lettuce_Crop", "Salată", "Lettuce", 3]}
const CROP_FACTS := {
	"pumpkin": ["Dovleacul crește pe cartofi... nu! Crește pe viță târâtoare și poate cântări peste 500 kg.", "Pumpkins grow on creeping vines and can weigh over 500 kg."],
	"tomato": ["Roșiile sunt de fapt fructe, nu legume, și au nevoie de mult soare.", "Tomatoes are botanically fruits and need lots of sun."],
	"corn": ["Porumbul e unul dintre cele mai cultivate cereale din lume, și din el se face și mămăligă!", "Corn is one of the most grown cereals in the world."],
	"carrot": ["Morcovul crește sub pământ; partea portocalie pe care o mâncăm e rădăcina.", "Carrots grow underground; the orange part is the root."],
	"watermelon": ["Pepenele e aproape numai apă (92%), perfect vara!", "Watermelon is 92% water."],
	"lettuce": ["Salata crește repede, în doar 6-8 săptămâni.", "Lettuce grows fast, in only 6-8 weeks."],
}

static func gen_farm(w, node: Node3D) -> void:
	var o := org_of(FARM)
	var saved = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(Vector2(o.x, o.z) - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("5a8f3a"), false)
	var F := "res://assets/farm/"
	model(node, F + "BigBarn.glb", o + Vector3(-45.0, 0, -45.0), 1.5, 0.0, true)
	model(node, F + "Barn.glb", o + Vector3(-20.0, 0, -50.0), 1.4, 0.0, true)
	model(node, F + "SmallBarn.glb", o + Vector3(8.0, 0, -50.0), 1.5, 0.0, true)
	model(node, F + "OpenBarn.glb", o + Vector3(36.0, 0, -48.0), 1.5, 0.0, true)
	model(node, F + "Silo.glb", o + Vector3(58.0, 0, -45.0), 1.6, 0.0, true, 0.8)
	model(node, F + "Windmill.glb", o + Vector3(55.0, 0, -15.0), 1.6, 0.0, true, 0.4)
	model(node, F + "ChickenCoop.glb", o + Vector3(-58.0, 0, -15.0), 1.6, 0.6, true)
	model(node, F + "Well.glb", o + Vector3(-45.0, 0, -22.0), 1.8, 0.0, true)
	for i in 8:
		model(node, F + "Fence.glb", o + Vector3(-60.0 + i * 5.9, 0, 64.0), 1.0, 0.0, true)
	var r := RandomNumberGenerator.new()
	r.seed = 4242
	var keys := CROPS.keys()
	var field := 0
	for fz in 3:
		for fx in 2:
			var kind: String = keys[(fz * 2 + fx) % keys.size()]
			var cinfo: Array = CROPS[kind]
			var fo := Vector3(-30.0 + fx * 46.0, 0, 0.0 + fz * 22.0)
			w._slab(Rect2(Vector2(o.x + fo.x - 18.0, o.z + fo.z - 8.0), Vector2(36.0, 16.0)), 0.04, 0.2, Color("6b4423"), false)
			label(node, w.tx(cinfo[1], cinfo[2]), o + fo + Vector3(0, 3.0, -9.0), 70, Color("fde68a"))
			for ix in 6:
				for iz in 3:
					var cp := o + fo + Vector3(-13.0 + ix * 5.2, 0, -5.0 + iz * 5.0)
					var h := model(node, F + cinfo[0] + ".glb", cp, -float(cinfo[3]) * 0.3, r.randf() * TAU, false)
					if h == null:
						continue
					var sb := StaticBody3D.new()
					sb.collision_layer = Game.L_WORLD
					var cs := CollisionShape3D.new()
					var bs := BoxShape3D.new()
					bs.size = Vector3(1.4, 1.4, 1.4)
					cs.shape = bs
					cs.position.y = 0.7
					sb.add_child(cs)
					h.add_child(sb)
					sb.set_meta("harvest", {"kind": kind, "hp": 1, "qty": 1})
					sb.set_meta("crop_vis", h)
	var ak := ["cow", "cow", "pig", "pig", "sheep", "sheep", "sheep", "llama", "horse2", "zebra"]
	for i in ak.size():
		var cr := Creature.new()
		cr.kind = ak[i]
		cr.arena = w
		node.add_child(cr)
		cr.global_position = o + Vector3(r.randf_range(-55, 55), 0.3, r.randf_range(-62, -28) if i % 2 == 0 else r.randf_range(42, 60))
	label(node, w.tx("FERMA · lovește culturile (F cuțit sau pumni) ca să le culegi, apoi vinde la magazin", "FARM · hit the crops (F knife or fists) to harvest, then sell at the shop"), o + Vector3(0, 8.0, 30.0), 90, Color("bbf7d0"))
	w.prop_parent = saved

# ---------------- muntele inzapezit ----------------
static func _trimesh(h: Node3D) -> void:
	if h == null:
		return
	# fetele se transforma in spatiul nodului (fara scara uriasa), altfel fizica nu le prinde
	var inv := h.global_transform.affine_inverse()
	for m in h.find_children("*", "MeshInstance3D", true, false):
		var xf: Transform3D = inv * m.global_transform
		var src: PackedVector3Array = m.mesh.get_faces()
		var out := PackedVector3Array()
		out.resize(src.size())
		for i in src.size():
			out[i] = xf * src[i]
		var shp := ConcavePolygonShape3D.new()
		shp.set_faces(out)
		shp.backface_collision = true
		var sb := StaticBody3D.new()
		sb.collision_layer = Game.L_WORLD
		var cs := CollisionShape3D.new()
		cs.shape = shp
		sb.add_child(cs)
		h.add_child(sb)

static func gen_snow(w, node: Node3D) -> void:
	var o := org_of(SNOW)
	var saved = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(Vector2(o.x, o.z) - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("eef2f7"), false)
	var mt := model(node, "res://assets/nature/mountains.glb", o + Vector3(0, -0.5, -22.0), 26.0)
	_trimesh(mt)
	var hl := model(node, "res://assets/nature/snowy_hills.glb", o + Vector3(38.0, -0.3, 45.0), 16.0, 0.5)
	_trimesh(hl)
	var B := CharacterBuilder
	for p in [Vector3(-20.0, 0, 40.0), Vector3(-8.0, 0, 52.0), Vector3(10.0, 0, 34.0)]:
		B.sphere(node, 1.0, Color("f8fafc"), o + p + Vector3(0, 0.9, 0))
		B.sphere(node, 0.7, Color("f8fafc"), o + p + Vector3(0, 2.2, 0))
		B.sphere(node, 0.48, Color("f8fafc"), o + p + Vector3(0, 3.2, 0))
		B.cone(node, 0.09, 0.5, Color("f97316"), o + p + Vector3(0, 3.2, -0.6), Vector3(-PI / 2, 0, 0))
		B.box(node, Vector3(0.9, 0.12, 0.9), Color("1f2937"), o + p + Vector3(0, 3.65, 0))
		B.box(node, Vector3(0.6, 0.5, 0.6), Color("1f2937"), o + p + Vector3(0, 3.95, 0))
	var r := RandomNumberGenerator.new()
	r.seed = 777
	var S := "res://assets/snow2/"
	var tnames := ["PineTree_Snow_1", "PineTree_Snow_2", "PineTree_Snow_3", "CommonTree_Snow_1", "CommonTree_Snow_2"]
	for i in 26:
		var c := Vector2(o.x + r.randf_range(-64, 64), o.z + r.randf_range(25, 66))
		if absf(c.x - o.x) < 26.0 and c.y - o.z < 58.0:
			continue
		model(node, S + tnames[r.randi() % tnames.size()] + ".glb", Vector3(c.x, 0, c.y), r.randf_range(7.0, 11.0), r.randf() * TAU, true, 0.25)
	for i in 8:
		var c2 := Vector2(o.x + r.randf_range(-62, 62), o.z + r.randf_range(24, 66))
		if absf(c2.x - o.x) < 26.0 and c2.y - o.z < 58.0:
			continue
		model(node, S + ("Rock_Snow_1.glb" if i % 2 == 0 else "Rock_Snow_2.glb"), Vector3(c2.x, 0, c2.y), r.randf_range(2.0, 3.5), r.randf() * TAU, true, 0.8)
	# telescaun + schior + stație de sănii
	model(node, S + "chairlift.glb", o + Vector3(-34.0, 0, 30.0), -14.0, 0.4, true, 0.3)
	model(node, S + "skier.glb", o + Vector3(-8.0, 0, 28.0), -2.2, 0.3)
	model(node, S + "skier.glb", o + Vector3(18.0, 0, 22.0), -2.2, -0.6)
	label(node, w.tx("PÂRTIE DE SANIE · urcă pe munte (jetpack sau pe jos) și coboară!", "SLED RUN · climb the mountain (jetpack or on foot) and slide down!"), o + Vector3(0, 5.5, 20.0), 90, Color("e0f2fe"))
	if not w.sled_spawned:
		w.sled_spawned = true
		for i in 3:
			var v: Car = w._make_vehicle("sled")
			v.global_position = o + Vector3(-4.0 + i * 4.0, 0.4, 18.0)
		var sk: Car = w._make_vehicle("skate")
		sk.global_position = o + Vector3(8.0, 0.4, 16.0)
	w._build_enterable(Vector2(o.x - 50.0, o.z + 50.0), 1, PI)
	label(node, w.tx("MUNTELE ÎNZĂPEZIT", "SNOWY MOUNTAIN"), o + Vector3(0, 8.0, 40.0), 150, Color("bae6fd"))
	var fx := SnowFx.new()
	fx.w = w
	node.add_child(fx)
	w.prop_parent = saved

class SnowFx extends Node3D:
	var w
	var parts: CPUParticles3D
	var top := 0.0
	func _ready() -> void:
		parts = CPUParticles3D.new()
		parts.amount = 400
		parts.lifetime = 4.0
		parts.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		parts.emission_box_extents = Vector3(30, 1, 30)
		parts.direction = Vector3(0, -1, 0)
		parts.gravity = Vector3(0, -2.0, 0)
		parts.initial_velocity_min = 2.0
		parts.initial_velocity_max = 4.0
		var qm := QuadMesh.new()
		qm.size = Vector2(0.12, 0.12)
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
		m.albedo_color = Color.WHITE
		qm.material = m
		parts.mesh = qm
		parts.emitting = false
		add_child(parts)
	func _process(_d: float) -> void:
		var p = w.player
		if p == null:
			return
		var o := Zones.org_of(Zones.SNOW)
		var pp: Vector3 = p.global_position
		var inside := absf(pp.x - o.x) < 70.0 and absf(pp.z - o.z) < 70.0
		parts.emitting = inside
		if inside:
			parts.global_position = pp + Vector3(0, 14, 0)
			if pp.y > 32.0 and not w.energy_seen.has("summit"):
				w.energy_seen["summit"] = true
				w.stat("summit")
				w.hud.show_center(w.tx("Ai ajuns pe vârful muntelui! Ce priveliște!", "You reached the summit! What a view!"), 5.0)
				Game.play_ui("good")

# ---------------- baza militara cu poligon ----------------
static func gen_base(w, node: Node3D) -> void:
	var o := org_of(BASE)
	var saved = w.prop_parent
	w.prop_parent = node
	w._slab(Rect2(Vector2(o.x, o.z) - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("8f8a6c"), false)
	var M := "res://assets/military/"
	# gard de jur imprejur (cu intrari pe mijloc)
	for i in 16:
		var t := -60.0 + i * 8.0
		if absf(t) > 6.0:
			model(node, M + "MetalFence.gltf", o + Vector3(t, 0, -64.0), 2.2, 0.0, true)
			model(node, M + "MetalFence.gltf", o + Vector3(t, 0, 64.0), 2.2, 0.0, true)
			model(node, M + "MetalFence.gltf", o + Vector3(-64.0, 0, t), 2.2, PI / 2, true)
			model(node, M + "MetalFence.gltf", o + Vector3(64.0, 0, t), 2.2, PI / 2, true)
	# poligonul de tragere: linia de tragere cu saci si tinte
	for x in [-12.0, -4.0, 4.0, 12.0]:
		model(node, M + "SackTrench.gltf", o + Vector3(x, 0, 30.0), 1.6, 0.0, true)
	label(node, w.tx("POLIGON DE TRAGERE", "SHOOTING RANGE"), o + Vector3(0, 7.0, 32.0), 120, Color("fde047"))
	for i in 10:
		var tp := o + Vector3(-18.0 + (i % 5) * 9.0, 0, -5.0 - int(i / 5) * 18.0)
		_target(w, node, tp)
	# obstacole si decor
	model(node, M + "Structure_3.gltf", o + Vector3(-45.0, 0, -40.0), 1.6)
	model(node, M + "Structure_1.gltf", o + Vector3(45.0, 0, -40.0), 1.6)
	model(node, M + "WaterTank_Platform.gltf", o + Vector3(48.0, 0, 20.0), 2.0, 0.0, true)
	model(node, M + "Tank.gltf", o + Vector3(-45.0, 0, 20.0), 2.2, 0.6, true)
	model(node, M + "Debris_BrokenCar.gltf", o + Vector3(-40.0, 0, 48.0), 1.2, 1.2, true)
	for p in [Vector3(30.0, 0, 45.0), Vector3(36.0, 0, 45.0), Vector3(-30.0, 0, -15.0)]:
		model(node, M + "Container_Long.gltf", o + p, 1.5, PI / 2, true)
	for p in [Vector3(-25.0, 0, 50.0), Vector3(-23.0, 0, 52.0), Vector3(25.0, 0, -50.0), Vector3(20.0, 0, -20.0)]:
		model(node, M + "Crate.gltf", o + p, 1.4, 0.3, true)
	for p in [Vector3(-52.0, 0, -5.0), Vector3(52.0, 0, -10.0)]:
		model(node, M + "Debris_Tires.gltf", o + p, 1.5, 0.0, true)
	for p in [Vector3(-34.0, 0, 30.0), Vector3(34.0, 0, -30.0), Vector3(0.0, 0, -50.0)]:
		model(node, M + "Barrier_Large.gltf", o + p, 1.3, 0.0, true)
	for i in 8:
		var bp := o + Vector3(-50.0 + (i % 4) * 33.0, 0, -28.0 + int(i / 4) * 52.0)
		_barrel(w, node, bp)
	for hp in [Vector3(0.0, 0, 50.0), Vector3(-55.0, 0, 55.0)]:
		_health(w, node, o + hp)
	label(node, w.tx("BAZA MILITARĂ DE ANTRENAMENT", "MILITARY TRAINING BASE"), o + Vector3(0, 10.0, 60.0), 130, Color("fca5a5"))
	w.prop_parent = saved

static func _target(w, node: Node3D, p: Vector3) -> void:
	var B := CharacterBuilder
	var pole := B.box(node, Vector3(0.15, 1.2, 0.15), Color("57534e"), p + Vector3(0, 0.6, 0))
	pole.name = "pole"
	var sb := StaticBody3D.new()
	sb.collision_layer = Game.L_WORLD
	node.add_child(sb)
	sb.global_position = p + Vector3(0, 1.2, 0)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(1.6, 1.6, 0.25)
	cs.shape = bs
	cs.position = Vector3(0, 0.8, 0)
	sb.add_child(cs)
	for r in [[0.8, "f8fafc"], [0.6, "dc2626"], [0.4, "f8fafc"], [0.2, "dc2626"]]:
		B.cyl(sb, r[0], 0.06 + (0.8 - r[0]) * 0.05, Color(r[1]), Vector3(0, 0.8, 0), Vector3(PI / 2, 0, 0))
	sb.set_meta("target", true)

static func _barrel(w, node: Node3D, p: Vector3) -> void:
	var h := model(node, "res://assets/military/ExplodingBarrel.gltf", p, 1.4, randf() * TAU, true)
	if h != null and h.has_meta("body"):
		var sb: StaticBody3D = h.get_meta("body")
		sb.set_meta("barrel", h)

static func _health(w, node: Node3D, p: Vector3) -> void:
	var a := Area3D.new()
	a.collision_layer = 0
	a.collision_mask = Game.L_BODY
	var cs := CollisionShape3D.new()
	var sp := SphereShape3D.new()
	sp.radius = 1.6
	cs.shape = sp
	a.add_child(cs)
	node.add_child(a)
	a.global_position = p
	model(a, "res://assets/military/Health.gltf", Vector3(0, 0.3, 0), 1.6)
	a.body_entered.connect(func(b):
		if b == w.player and a.visible and b.hp < b.max_hp:
			b.hp = minf(b.max_hp, b.hp + 50.0)
			w.say(w.tx("+50 viață", "+50 health"))
			Game.play_ui("good")
			a.visible = false
			a.get_tree().create_timer(30.0).timeout.connect(func():
				if is_instance_valid(a):
					a.visible = true))

class Spinner extends Node:
	var blades: Array = []
	func _process(delta: float) -> void:
		for b in blades:
			if is_instance_valid(b):
				b.rotate_object_local(Vector3(0, 0, 1), delta * 1.6)

# Cursa de karting: 3 karturi conduse de calculator merg pe circuit; jucatorul face ture.
class KartRace extends Node3D:
	var w
	var ai: Array = []
	var ai_s: Array = []
	var ai_spd: Array = []
	var ai_lane: Array = []
	var ai_total: Array = []
	var p_last := -1.0
	var p_sector := 0
	var lap_t := 0.0
	var best := 0.0
	var race_laps := 0
	var race_on := false
	func _ready() -> void:
		var o := Zones.org_of(Zones.KART)
		for i in 3:
			var body := AnimatableBody3D.new()
			body.collision_layer = Game.L_WORLD
			body.sync_to_physics = false
			var cs := CollisionShape3D.new()
			var bs := BoxShape3D.new()
			bs.size = Vector3(1.4, 1.2, 2.2)
			cs.shape = bs
			cs.position.y = 0.6
			body.add_child(cs)
			add_child(body)
			Zones.model(body, "res://assets/kenney/car/%s.glb" % Zones.KARTS[i], Vector3.ZERO, 1.7, PI)
			ai.append(body)
			ai_s.append(-8.0 - i * 7.0)
			ai_spd.append(15.5 + i * 1.3)
			ai_lane.append([-2.5, 0.0, 2.5][i])
			ai_total.append(0.0)
			body.global_position = o + Zones.track_pos(ai_s[i])
	func _physics_process(delta: float) -> void:
		var o := Zones.org_of(Zones.KART)
		for i in ai.size():
			var sp: float = ai_spd[i] * (0.97 + 0.06 * sin(Time.get_ticks_msec() / 1000.0 * 0.5 + i))
			ai_s[i] += sp * delta
			ai_total[i] += sp * delta
			var c := Zones.track_pos(ai_s[i])
			var c2 := Zones.track_pos(ai_s[i] + 1.0)
			var dir := (c2 - c).normalized()
			var nrm := Vector3(dir.z, 0, -dir.x)
			ai[i].global_position = o + c + nrm * ai_lane[i] + Vector3(0, 0.05, 0)
			ai[i].rotation.y = atan2(-dir.x, -dir.z)
		if w.active_mission == "kart" and not race_on:
			race_on = true
			start_race()
			w.say(w.tx("Cursa a început! Fă 3 ture înaintea celorlalte karturi.", "The race is on! Do 3 laps before the other karts."))
		elif w.active_mission != "kart":
			race_on = false
		var p = w.player
		if p == null or not p.alive:
			return
		var pos: Vector3 = (p.car.global_position if p.driving and p.car != null else p.global_position) - o
		if absf(pos.x) > 70.0 or absf(pos.z) > 70.0:
			p_last = -1.0
			return
		if not p.driving or not Zones.on_track(pos):
			return
		lap_t += delta
		var s := Zones.track_s(pos)
		var P := Zones.track_len()
		var sector := int(s / (P / 4.0))
		if p_last >= 0.0 and p_last > P * 0.85 and s < P * 0.15:
			if p_sector == 3 and lap_t > 8.0:
				_lap_done()
			p_sector = 0
			lap_t = 0.0
		elif sector == p_sector + 1:
			p_sector = sector
		p_last = s
	func _lap_done() -> void:
		var t := lap_t
		lap_t = 0.0
		var rec := best <= 0.0 or t < best
		if rec:
			best = t
		w.stat("kart_lap")
		var msg: String = w.tx("Tură completă: %.1f s", "Lap done: %.1f s") % t
		if rec:
			msg += w.tx("  · RECORD NOU!", "  · NEW RECORD!")
		else:
			msg += w.tx("  (record %.1f s)", "  (best %.1f s)") % best
		if w.active_mission == "kart":
			race_laps += 1
			var mine: float = race_laps * Zones.track_len()
			var place := 1
			for tot in ai_total:
				if tot > mine:
					place += 1
			msg += w.tx("  · Locul %d din 4", "  · Place %d of 4") % place
			if race_laps >= 3 and place == 1:
				w.coins += 100
				msg += w.tx("  · AI CÂȘTIGAT CURSA! +100", "  · YOU WON THE RACE! +100")
		w.hud.show_center(msg, 4.0)
		Game.play_ui("good")
	func start_race() -> void:
		race_laps = 0
		for i in ai.size():
			ai_total[i] = 0.0
