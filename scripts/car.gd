class_name Car
extends CharacterBody3D
# Masina simpla (arcade). Y: urci / cobori.

var max_speed := 24.0
var turn := 1.7
var follow_cam := true
var vname := ["Mașină", "Car"]
var arena
var driver
var speed := 0.0
var wheels: Array = []
var front: Array = []
var body_color := Color("ef4444")

const ROFF := {"sled": 0.35, "skate": 0.2, "moto": 0.5, "bike": 0.55, "scooter": 0.35, "kayak": 0.2, "carriage": 1.0}
const KINDS := {
	"car": {"name": ["Mașină", "Car"], "max": 60.0, "turn": 1.7, "size": Vector3(2.0, 1.2, 4.2)},
	"truck": {"name": ["TIR", "Truck"], "max": 42.0, "turn": 0.9, "size": Vector3(2.8, 3.2, 10.0)},
	"bus": {"name": ["Autobuz", "Bus"], "max": 36.0, "turn": 1.1, "size": Vector3(2.6, 3.0, 8.5)},
	"moto": {"name": ["Motocicletă", "Motorcycle"], "max": 75.0, "turn": 2.0, "size": Vector3(0.8, 1.3, 2.2)},
	"bike": {"name": ["Bicicletă", "Bicycle"], "max": 20.0, "turn": 2.2, "size": Vector3(0.7, 1.2, 1.9)},
	"scooter": {"name": ["Trotinetă electrică", "E-scooter"], "max": 30.0, "turn": 2.2, "size": Vector3(0.6, 1.2, 1.4)},
	"taxi": {"name": ["Taxi", "Taxi"], "max": 62.0, "turn": 1.7, "size": Vector3(2.0, 1.4, 4.2), "glb": "taxi", "scl": 1.5},
	"police": {"name": ["Mașină de poliție", "Police car"], "max": 72.0, "turn": 1.8, "size": Vector3(2.0, 1.4, 4.4), "glb": "police", "scl": 1.5},
	"ambulance": {"name": ["Ambulanță", "Ambulance"], "max": 58.0, "turn": 1.5, "size": Vector3(2.1, 2.0, 5.0), "glb": "ambulance", "scl": 1.5},
	"firetruck": {"name": ["Mașină de pompieri", "Fire truck"], "max": 46.0, "turn": 1.2, "size": Vector3(2.2, 2.2, 5.6), "glb": "firetruck", "scl": 1.6},
	"garbage": {"name": ["Camion de gunoi", "Garbage truck"], "max": 38.0, "turn": 1.1, "size": Vector3(2.2, 2.4, 5.4), "glb": "garbage-truck", "scl": 1.6},
	"tractor": {"name": ["Tractor", "Tractor"], "max": 26.0, "turn": 1.4, "size": Vector3(2.0, 2.4, 3.4), "glb": "tractor", "scl": 1.6},
	"race": {"name": ["Mașină de curse", "Race car"], "max": 95.0, "turn": 2.0, "size": Vector3(2.0, 1.2, 4.2), "glb": "race", "scl": 1.5},
	"delivery": {"name": ["Furgonetă", "Delivery van"], "max": 50.0, "turn": 1.4, "size": Vector3(2.1, 2.3, 5.0), "glb": "delivery", "scl": 1.5},
	"kart": {"name": ["Kart", "Go-kart"], "max": 68.0, "turn": 2.5, "size": Vector3(1.4, 1.0, 2.2)},
	"future": {"name": ["Mașină de curse din viitor", "Future race car"], "max": 110.0, "turn": 2.1, "size": Vector3(2.0, 1.2, 4.2), "glb": "race-future", "scl": 1.5},
	"excavator": {"name": ["Excavator", "Excavator"], "max": 22.0, "turn": 1.2, "size": Vector3(2.2, 2.4, 3.6), "glb": "tractor-shovel", "scl": 1.7},
	"sled": {"name": ["Sanie", "Sled"], "max": 55.0, "turn": 2.0, "size": Vector3(1.0, 0.8, 2.0), "fit": 2.2, "path": "res://assets/snow2/sled.glb", "yaw": 0.0},
	"skate": {"name": ["Skateboard", "Skateboard"], "max": 26.0, "turn": 2.6, "size": Vector3(0.5, 0.6, 1.2), "fit": 1.2, "path": "res://assets/snow2/long-board-skateboard.glb", "yaw": 0.0},
	"schoolbus": {"name": ["Autobuz școlar", "School bus"], "max": 36.0, "turn": 1.1, "size": Vector3(2.6, 3.0, 9.0), "fit": 9.0, "path": "res://assets/vehicles2/SchoolBus.glb", "yaw": 0.0},
	"sports": {"name": ["Mașină sport", "Sports car"], "max": 100.0, "turn": 2.0, "size": Vector3(1.9, 1.2, 4.2), "fit": 4.4, "path": "res://assets/vehicles2/SportsCar.glb", "yaw": 0.0},
	"sports2": {"name": ["Mașină sport 2", "Sports car 2"], "max": 105.0, "turn": 2.0, "size": Vector3(1.9, 1.2, 4.2), "fit": 4.4, "path": "res://assets/vehicles2/SportsCar2.glb", "yaw": 0.0},
	"suv2": {"name": ["SUV", "SUV"], "max": 70.0, "turn": 1.7, "size": Vector3(2.1, 1.6, 4.4), "fit": 4.6, "path": "res://assets/vehicles2/SUV.glb", "yaw": 0.0},
	"train": {"name": ["Tren de mare viteză", "High-speed train"], "max": 90.0, "turn": 0.55, "size": Vector3(2.4, 2.6, 12.0), "fit": 12.0, "path": "res://assets/vehicles2/HighSpeed_Front.glb", "yaw": 0.0},
	"viking": {"name": ["Barcă vikingă", "Viking boat"], "max": 22.0, "turn": 1.3, "size": Vector3(2.0, 1.2, 4.6), "fit": 5.0, "path": "res://assets/vehicles2/Viking boat.glb", "yaw": 0.0},
	"sailboat": {"name": ["Velier", "Sailboat"], "max": 18.0, "turn": 1.2, "size": Vector3(2.0, 1.2, 4.6), "fit": 5.5, "path": "res://assets/vehicles2/BoatWSail.glb", "yaw": 0.0},
	"cruise": {"name": ["Vapor de croazieră", "Cruise ship"], "max": 16.0, "turn": 0.6, "size": Vector3(4.0, 3.0, 18.0), "fit": 20.0, "path": "res://assets/vehicles2/CruiseShip.glb", "yaw": 0.0},
	"boat": {"name": ["Barcă", "Boat"], "max": 26.0, "turn": 1.3, "size": Vector3(2.2, 1.0, 5.0)},
	"kayak": {"name": ["Caiac", "Kayak"], "max": 9.0, "turn": 1.8, "size": Vector3(0.8, 0.5, 3.2)},
	"carriage": {"name": ["Căruță cu cai", "Horse carriage"], "max": 18.0, "turn": 1.5, "size": Vector3(2.0, 2.0, 5.5)},
}
var kind := "car"
var marker: Label3D
var half_h := 1.5
var ai := false
var ai_speed := 12.0
var hit_cd := 0.0
var hp := 100.0
var rider := false
var max_hp := 100.0
var wrecked := false
var cam_dist := 7.5
var smoke_t := 0.0
var _body_mats: Array = []

func take_damage(amount: float, attacker = null, _head := false, _slow := false) -> void:
	if wrecked:
		return
	hp -= amount
	_damage_look()
	if arena != null and arena.has_method("on_damage") and attacker != null and attacker == arena.player and driver != arena.player:
		arena.on_damage(self, attacker, amount, false)
	if hp <= 0.0:
		_wreck()

var _glb_done := false
var glb_root: Node3D
var _dmg_meshes: Array = []

func _attach_glb(path: String, scl: float, yaw_deg: float) -> bool:
	if not ResourceLoader.exists(path):
		return false
	var ps = load(path)
	if ps == null:
		return false
	glb_root = ps.instantiate()
	glb_root.scale = Vector3.ONE * scl
	glb_root.rotation_degrees.y = yaw_deg
	add_child(glb_root)
	return true

func _fit_info(path: String, longest: float) -> Array:
	if not ResourceLoader.exists(path):
		return []
	var ps = load(path)
	if ps == null:
		return []
	var n: Node3D = ps.instantiate()
	var acc := []
	Zones._aabb(n, Transform3D(), acc)
	if acc.is_empty():
		return []
	var a: AABB = acc[0]
	var scl := longest / maxf(a.size.x, maxf(a.size.y, a.size.z))
	return [n, a, scl]

# model normalizat: cea mai lunga latura = longest, baza pe sol, centrat; lungimea pe axa Z
func _attach_fit(path: String, longest: float, yaw_deg: float) -> bool:
	var inf := _fit_info(path, longest)
	if inf.is_empty():
		return false
	var n: Node3D = inf[0]
	var a: AABB = inf[1]
	var scl: float = inf[2]
	var holder := Node3D.new()
	holder.rotation_degrees.y = yaw_deg
	# daca lungimea e pe X, rotim 90 grade ca sa fie pe Z
	if a.size.x > a.size.z * 1.3:
		holder.rotation_degrees.y += 90.0
	var ctr := a.get_center()
	n.scale = Vector3.ONE * scl
	n.position = -Vector3(ctr.x, a.position.y, ctr.z) * scl
	holder.add_child(n)
	add_child(holder)
	glb_root = holder
	return true

func _attach_fit_at(path: String, longest: float, pos: Vector3) -> void:
	var keep := glb_root
	if _attach_fit(path, longest, 0.0):
		glb_root.position = pos
	glb_root = keep

func _glb_meshes(n: Node, out: Array) -> void:
	if n is MeshInstance3D:
		out.append(n)
	for ch in n.get_children():
		_glb_meshes(ch, out)

func _damage_look() -> void:
	if glb_root != null:
		if _dmg_meshes.is_empty():
			var ms: Array = []
			_glb_meshes(glb_root, ms)
			for m in ms:
				for i in m.mesh.get_surface_count():
					var base = m.get_active_material(i)
					if base is StandardMaterial3D:
						var dup: StandardMaterial3D = base.duplicate()
						m.set_surface_override_material(i, dup)
						_dmg_meshes.append([dup, dup.albedo_color])
		var k0 := clampf(1.0 - hp / max_hp, 0.0, 1.0)
		for e in _dmg_meshes:
			e[0].albedo_color = e[1].lerp(Color("1c1917"), k0 * 0.75)
		return
	if _dmg_meshes.is_empty():
		for ch in get_children():
			if ch is MeshInstance3D and ch.material_override is StandardMaterial3D:
				var m: StandardMaterial3D = ch.material_override
				if m.albedo_color.is_equal_approx(body_color) or m.albedo_color.is_equal_approx(body_color.darkened(0.15)):
					var dup: StandardMaterial3D = m.duplicate()
					ch.material_override = dup
					_dmg_meshes.append([dup, m.albedo_color])
	var k := clampf(1.0 - hp / max_hp, 0.0, 1.0)
	for e in _dmg_meshes:
		e[0].albedo_color = e[1].lerp(Color("1c1917"), k * 0.75)

func _wreck() -> void:
	wrecked = true
	hp = 0.0
	if driver != null:
		var d = driver
		if arena.has_method("force_exit_car"):
			arena.force_exit_car()
		d.take_damage(25.0, null)
	arena._explode(global_position + Vector3(0, 1.0, 0), 5.0, 30.0, arena.player if arena.player != null else null)
	_debris()
	if arena.has_method("stat"):
		arena.stat("wreck")
	var wm: Array = []
	_glb_meshes(self, wm)
	for ch in wm:
		ch.material_override = CharacterBuilder.mat(Color("27272a"))
	speed = 0.0
	if marker:
		marker.visible = false
	get_tree().create_timer(20.0).timeout.connect(func():
		if is_instance_valid(self) and driver == null:
			queue_free())

func repair() -> void:
	if not wrecked:
		hp = max_hp
		_damage_look()

func _wheel(pos: Vector3, r: float, wd: float, col := Color("1f2937"), is_front := false) -> void:
	var w := Node3D.new()
	w.position = pos
	add_child(w)
	CharacterBuilder.cyl(w, r, wd, col, Vector3.ZERO, Vector3(0, 0, PI / 2))
	CharacterBuilder.box(w, Vector3(wd + 0.02, r * 0.3, r * 0.3), Color("cbd5e1"), Vector3.ZERO)
	wheels.append(w)
	if is_front:
		front.append(w)

func _add_marker(h: float) -> void:
	marker = Label3D.new()
	marker.text = "%s  [Y]" % Game.pick(vname)
	marker.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	marker.font_size = 40
	marker.pixel_size = 0.006
	marker.outline_size = 10
	marker.fixed_size = false
	marker.modulate = Color("fde047")
	marker.position = Vector3(0, h + 0.8, 0)
	marker.no_depth_test = true
	marker.visible = false
	add_child(marker)

func _process(_d: float) -> void:
	if marker == null or arena == null:
		return
	marker.visible = not wrecked and driver == null and arena.player != null and arena.player.alive and global_position.distance_to(arena.player.global_position) < 22.0

func _ready() -> void:
	var def: Dictionary = KINDS[kind]
	vname = def.name
	max_speed = def.max
	turn = def.turn
	collision_layer = Game.L_BODY
	collision_mask = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = def.size
	cs.shape = bs
	cs.position.y = def.size.y / 2.0
	add_child(cs)
	rider = kind in ["moto", "bike", "scooter", "kayak", "carriage", "sled", "skate"]
	if kind in ["truck", "bus", "carriage"]:
		max_hp = 160.0
	hp = max_hp
	var B := CharacterBuilder
	var c := body_color
	if def.has("fit"):
		_glb_done = _attach_fit(def.path, def.fit, def.yaw)
		if _glb_done and kind == "train":
			for wi in 2:
				_attach_fit_at("res://assets/vehicles2/HighSpeed_Wagon.glb", 11.2, Vector3(0, 0, 11.6 * (wi + 1)))
	elif def.has("glb"):
		_glb_done = _attach_glb("res://assets/kenney/car/%s.glb" % def.glb, def.scl, 180.0)
	elif kind == "car":
		var vs := ["sedan", "sedan-sports", "suv", "suv-luxury", "hatchback-sports", "taxi", "police", "van"]
		_glb_done = _attach_glb("res://assets/kenney/car/%s.glb" % vs[randi() % vs.size()], 1.4, 180.0)
	elif kind == "kart":
		var ks := ["kart-oobi", "kart-oodi", "kart-ooli", "kart-oopi", "kart-oozi"]
		_glb_done = _attach_glb("res://assets/kenney/car/%s.glb" % ks[randi() % ks.size()], 1.7, 180.0)
	elif kind == "boat":
		_glb_done = _attach_glb("res://assets/kenney/boats/boat-speed-a.glb", 1.5, 180.0)
	elif kind == "kayak":
		_glb_done = _attach_glb("res://assets/kenney/boats/boat-row-small.glb", 0.9, 270.0)
	match kind:
		"boat" when _glb_done:
			pass
		"kayak" when _glb_done:
			pass
		"boat":
			B.box(self, Vector3(2.0, 0.6, 4.2), c, Vector3(0, 0.45, 0.3))
			B.box(self, Vector3(1.4, 0.6, 1.6), c, Vector3(0, 0.45, -2.3), Vector3(0, 0, 0))
			B.cone(self, 0.95, 1.4, c, Vector3(0, 0.45, -2.9), Vector3(-PI / 2, 0, 0), 4)
			B.box(self, Vector3(1.6, 0.9, 0.12), Color("93c5fd"), Vector3(0, 1.2, -0.6))
			B.box(self, Vector3(1.8, 0.1, 1.0), Color("e5e7eb"), Vector3(0, 0.8, 1.3))
			B.box(self, Vector3(0.3, 0.5, 0.4), Color("27272a"), Vector3(0, 0.7, 2.5))
		"kayak":
			var kc := c
			B.box(self, Vector3(0.6, 0.3, 2.4), kc, Vector3(0, 0.25, 0))
			B.cone(self, 0.3, 0.8, kc, Vector3(0, 0.25, -1.5), Vector3(-PI / 2, 0, 0), 6)
			B.cone(self, 0.3, 0.8, kc, Vector3(0, 0.25, 1.5), Vector3(PI / 2, 0, 0), 6)
			B.box(self, Vector3(0.9, 0.04, 0.08), Color("e5e7eb"), Vector3(0, 0.7, -0.2), Vector3(0, 0.3, 0.3))
		"car" when not _glb_done:
			B.box(self, Vector3(1.9, 0.7, 4.0), c, Vector3(0, 0.75, 0))
			B.box(self, Vector3(1.7, 0.6, 2.0), c.darkened(0.15), Vector3(0, 1.4, 0.3))
			B.box(self, Vector3(1.6, 0.45, 1.8), Color("93c5fd"), Vector3(0, 1.45, 0.3))
			for x in [0.6, -0.6]:
				B.box(self, Vector3(0.35, 0.18, 0.05), Color("fef08a"), Vector3(x, 0.85, -2.02), Vector3.ZERO, true)
				B.box(self, Vector3(0.35, 0.18, 0.05), Color("dc2626"), Vector3(x, 0.85, 2.02), Vector3.ZERO, true)
			for x in [-1.0, 1.0]:
				for z in [-1.3, 1.3]:
					_wheel(Vector3(x, 0.4, z), 0.4, 0.3, Color("1f2937"), z < 0.0)
		"truck":
			B.box(self, Vector3(2.5, 2.2, 2.4), c, Vector3(0, 1.8, -3.6))
			B.box(self, Vector3(2.3, 0.9, 0.1), Color("93c5fd"), Vector3(0, 2.4, -4.85))
			B.box(self, Vector3(2.7, 2.8, 6.2), Color("e5e7eb"), Vector3(0, 2.2, 1.3))
			B.box(self, Vector3(2.5, 0.5, 9.4), Color("27272a"), Vector3(0, 0.75, 0))
			for z in [-3.6, 0.6, 2.2]:
				for x in [-1.25, 1.25]:
					_wheel(Vector3(x, 0.55, z), 0.55, 0.4, Color("111827"), z < -3.0)
			for x in [0.9, -0.9]:
				B.box(self, Vector3(0.4, 0.2, 0.05), Color("fef08a"), Vector3(x, 1.0, -4.82), Vector3.ZERO, true)
		"bus":
			B.box(self, Vector3(2.5, 2.7, 8.2), c, Vector3(0, 1.8, 0))
			B.box(self, Vector3(2.52, 0.9, 7.6), Color("93c5fd"), Vector3(0, 2.3, 0))
			B.box(self, Vector3(2.4, 0.9, 0.1), Color("bfdbfe"), Vector3(0, 2.3, -4.12))
			B.box(self, Vector3(2.52, 0.12, 8.0), Color("f8fafc"), Vector3(0, 1.6, 0))
			for x in [-1.2, 1.2]:
				for z in [-2.6, 2.6]:
					_wheel(Vector3(x, 0.5, z), 0.5, 0.4, Color("111827"), z < 0.0)
		"moto":
			B.box(self, Vector3(0.3, 0.35, 1.3), c, Vector3(0, 0.8, 0))
			B.box(self, Vector3(0.3, 0.12, 0.6), Color("27272a"), Vector3(0, 1.05, 0.3))
			B.box(self, Vector3(0.8, 0.07, 0.07), Color("94a3b8"), Vector3(0, 1.35, -0.7))
			B.box(self, Vector3(0.16, 0.16, 0.05), Color("fef08a"), Vector3(0, 1.1, -0.95), Vector3.ZERO, true)
			_wheel(Vector3(0, 0.38, -0.85), 0.38, 0.18, Color("111827"), true)
			_wheel(Vector3(0, 0.38, 0.85), 0.38, 0.18, Color("111827"))
		"bike":
			B.box(self, Vector3(0.05, 0.05, 1.2), c, Vector3(0, 0.75, 0), Vector3(0.3, 0, 0))
			B.box(self, Vector3(0.6, 0.05, 0.05), Color("94a3b8"), Vector3(0, 1.1, -0.65))
			B.box(self, Vector3(0.14, 0.05, 0.3), Color("27272a"), Vector3(0, 1.0, 0.35))
			_wheel(Vector3(0, 0.4, -0.75), 0.4, 0.06, Color("111827"), true)
			_wheel(Vector3(0, 0.4, 0.75), 0.4, 0.06, Color("111827"))
		"scooter":
			B.box(self, Vector3(0.3, 0.08, 1.0), c, Vector3(0, 0.3, 0.1))
			B.box(self, Vector3(0.06, 0.9, 0.06), Color("94a3b8"), Vector3(0, 0.75, -0.55))
			B.box(self, Vector3(0.5, 0.05, 0.05), Color("27272a"), Vector3(0, 1.2, -0.55))
			B.box(self, Vector3(0.1, 0.1, 0.05), Color("22d3ee"), Vector3(0, 1.0, -0.6), Vector3.ZERO, true)
			_wheel(Vector3(0, 0.2, -0.55), 0.2, 0.08, Color("111827"), true)
			_wheel(Vector3(0, 0.2, 0.6), 0.2, 0.08, Color("111827"))
		"carriage":
			var wood := Color("92400e")
			B.box(self, Vector3(1.8, 0.2, 2.6), wood, Vector3(0, 0.9, 1.0))
			B.box(self, Vector3(1.8, 1.0, 0.15), wood.darkened(0.2), Vector3(0, 1.5, 2.2))
			B.box(self, Vector3(0.12, 1.4, 0.12), wood, Vector3(0.85, 1.6, -0.1))
			B.box(self, Vector3(0.12, 1.4, 0.12), wood, Vector3(-0.85, 1.6, -0.1))
			B.box(self, Vector3(2.0, 0.1, 2.6), Color("7f1d1d"), Vector3(0, 2.35, 1.0))
			B.box(self, Vector3(0.1, 0.1, 2.2), wood, Vector3(0.3, 0.8, -2.0))
			B.box(self, Vector3(0.1, 0.1, 2.2), wood, Vector3(-0.3, 0.8, -2.0))
			for sx in [-1.0, 1.0]:
				B.box(self, Vector3(0.55, 0.6, 1.4), Color("8b5a2b"), Vector3(0.45 * sx, 1.2, -2.8))
				B.box(self, Vector3(0.25, 0.9, 0.3), Color("8b5a2b"), Vector3(0.45 * sx, 1.7, -3.6), Vector3(-0.5, 0, 0))
				B.box(self, Vector3(0.22, 0.25, 0.4), Color("8b5a2b"), Vector3(0.45 * sx, 2.1, -3.9))
				for z in [-2.4, -3.2]:
					B.box(self, Vector3(0.1, 0.8, 0.1), Color("6b4423"), Vector3(0.6 * sx, 0.45, z))
					B.box(self, Vector3(0.1, 0.8, 0.1), Color("6b4423"), Vector3(0.3 * sx, 0.45, z))
			for x in [-1.0, 1.0]:
				_wheel(Vector3(x, 0.6, 1.0), 0.6, 0.12, wood.darkened(0.3))
	_add_marker(def.size.y)

func _boat_physics(delta: float) -> void:
	var thr := 0.0
	var st := 0.0
	if driver != null and not wrecked:
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
	var in_w: bool = arena.is_water_at(global_position + Vector3(0, 0.3, 0))
	if in_w:
		if thr != 0.0:
			speed = move_toward(speed, thr * max_speed * Game.speed_mult * (1.0 if thr > 0.0 else 0.4), max_speed * 0.5 * delta)
		else:
			speed = move_toward(speed, 0.0, 3.0 * delta)
	else:
		speed = move_toward(speed, 0.0, 30.0 * delta)
	if absf(speed) > 0.5:
		rotation.y += st * turn * delta * signf(speed) * clampf(absf(speed) / 5.0, 0.3, 1.0)
	var fwd := -global_basis.z
	velocity.x = fwd.x * speed
	velocity.z = fwd.z * speed
	if in_w:
		velocity.y = (-0.15 - global_position.y) * 6.0
	else:
		velocity.y -= 24.0 * delta
	move_and_slide()
	var b_hit := false
	for bi in get_slide_collision_count():
		var bn := get_slide_collision(bi).get_normal()
		if absf(bn.y) < 0.5:
			b_hit = true
	if b_hit and absf(speed) > 6.0:
		take_damage(absf(speed) * 0.5)
		speed *= 0.4
	rotation.z = lerpf(rotation.z, -st * 0.15 * clampf(speed / max_speed, 0.0, 1.0), minf(1.0, delta * 3.0))
	if driver != null:
		driver.global_position = global_position + Vector3(0, 0.3 if kind == "kayak" else 0.8, 0)

func _physics_process(delta: float) -> void:
	if wrecked:
		velocity = Vector3(0, velocity.y - 24.0 * delta, 0)
		move_and_slide()
		return
	if hp < max_hp * 0.35:
		smoke_t -= delta
		if smoke_t <= 0.0:
			smoke_t = 0.35
			arena._burst(global_position + Vector3(0, 1.4, 0), Vector3.UP, Color("52525b"), 3, 0.35, 2.5, 1.0)
	if kind in ["boat", "kayak", "viking", "sailboat", "cruise"]:
		_boat_physics(delta)
		return
	var thr := 0.0
	var st := 0.0
	if driver != null:
		thr = Input.get_axis("back", "forward")
		st = Input.get_axis("right", "left")
	elif ai:
		hit_cd = maxf(0.0, hit_cd - delta)
		thr = 0.0
		var blocked := false
		var fwd0 := -global_basis.z
		var q := PhysicsRayQueryParameters3D.create(global_position + Vector3(0, 1.0, 0) + fwd0 * 3.0, global_position + Vector3(0, 1.0, 0) + fwd0 * 11.0, Game.L_BODY | Game.L_WORLD, [get_rid()])
		if not get_world_3d().direct_space_state.intersect_ray(q).is_empty():
			blocked = true
		if blocked:
			speed = move_toward(speed, 0.0, 30.0 * delta)
		else:
			speed = move_toward(speed, ai_speed, 10.0 * delta)
		if absf(global_position.x) > 66.0 or absf(global_position.z) > 66.0:
			rotation.y += PI
			global_position += -global_basis.z * 3.0
		var pl: Player = arena.player
		if pl != null and pl.alive and hit_cd <= 0.0 and speed > 4.0 and pl.global_position.distance_to(global_position + fwd0 * 2.0) < 2.4:
			hit_cd = 1.2
			pl.take_damage(15.0, null)
	if ai and driver == null:
		pass
	elif thr != 0.0:
		speed = move_toward(speed, thr * max_speed * Game.speed_mult * (1.0 if thr > 0.0 else 0.4), max_speed * 0.9 * delta)
	else:
		speed = move_toward(speed, 0.0, 8.0 * delta)
	if driver != null and Input.is_action_pressed("jump"):
		speed = move_toward(speed, 0.0, 30.0 * delta)
	if driver != null and absf(speed) > max_speed * Game.speed_mult:
		speed = move_toward(speed, signf(speed) * max_speed * Game.speed_mult, 40.0 * delta)
	if arena.is_water_at(global_position + Vector3(0, 0.3, 0)):
		speed = move_toward(speed, 0.0, 25.0 * delta)
	if absf(speed) > 0.5:
		rotation.y += st * turn * delta * signf(speed) * clampf(absf(speed) / 8.0, 0.3, 1.0) * (1.0 - 0.5 * clampf(absf(speed) / max_speed, 0.0, 1.0))
	var fwd := -global_basis.z
	velocity.x = fwd.x * speed
	velocity.z = fwd.z * speed
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity.y -= 24.0 * delta
	move_and_slide()
	var wall_hit := false
	for ci in get_slide_collision_count():
		var cn := get_slide_collision(ci).get_normal()
		if absf(cn.y) < 0.5 and cn.dot(-global_basis.z) < -0.35:
			wall_hit = true
	if wall_hit and absf(speed) > 4.0:
		if absf(speed) > 10.0:
			take_damage((absf(speed) - 10.0) * 1.3)
		speed *= 0.4
	for w in wheels:
		w.rotation.x -= speed * delta * 2.0
	for w in front:
		w.rotation.y = -st * 0.4
	if driver != null:
		driver.global_position = global_position + Vector3(0, ROFF.get(kind, 0.6), 0)
		if absf(speed) > 6.0:
			for c in get_tree().get_nodes_in_group("creature"):
				if c == self:
					continue
				if c.alive and c.global_position.distance_to(global_position + fwd * 1.5) < 2.4:
					c.take_damage(absf(speed) * 4.0, driver)

const DEBRIS := ["debris-bumper", "debris-door", "debris-tire", "debris-plate-a", "debris-spoiler-a", "debris-drivetrain"]

func _debris() -> void:
	# bucati din masina care zboara la explozie (dispar dupa cateva secunde)
	for i in 5:
		var path := "res://assets/kenney/car/%s.glb" % DEBRIS[randi() % DEBRIS.size()]
		if not ResourceLoader.exists(path):
			return
		var rb := RigidBody3D.new()
		rb.collision_layer = 0
		rb.collision_mask = Game.L_WORLD
		rb.mass = 2.0
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = Vector3(0.8, 0.4, 0.8)
		cs.shape = bs
		rb.add_child(cs)
		var m: Node3D = load(path).instantiate()
		m.scale = Vector3.ONE * 1.5
		rb.add_child(m)
		get_parent().add_child(rb)
		rb.global_position = global_position + Vector3(randf_range(-1, 1), 1.2, randf_range(-1.5, 1.5))
		rb.linear_velocity = Vector3(randf_range(-7, 7), randf_range(6, 11), randf_range(-7, 7))
		rb.angular_velocity = Vector3(randf_range(-6, 6), randf_range(-6, 6), randf_range(-6, 6))
		var tw := rb.create_tween()
		tw.tween_interval(7.0)
		tw.tween_property(m, "scale", Vector3.ONE * 0.01, 0.6)
		tw.tween_callback(rb.queue_free)
