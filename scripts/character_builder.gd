class_name CharacterBuilder
# Construieste personajul din primitive 3D. Fata personajului = -Z.

const HEADS := [
	["human", "Om", "Human"], ["cat", "Pisică", "Cat"], ["dog", "Câine", "Dog"], ["bear", "Urs", "Bear"],
	["rabbit", "Iepure", "Rabbit"], ["robot", "Robot", "Robot"], ["dino", "Dinozaur", "Dino"],
	["fox", "Vulpe", "Fox"], ["panda", "Panda", "Panda"], ["frog", "Broască", "Frog"],
]
const HATS := [
	["none", "Fără", "None"], ["cap", "Șapcă", "Cap"], ["crown", "Coroană", "Crown"], ["wizard", "Vrăjitor", "Wizard"],
	["helmet", "Cască", "Helmet"], ["headphones", "Căști audio", "Headphones"], ["cowboy", "Cowboy", "Cowboy"], ["party", "Petrecere", "Party"],
]
const HEAD_COLORS := {
	"human": "f2c6a0", "cat": "f59e0b", "dog": "c08457", "bear": "7c4a21", "rabbit": "e5e7eb",
	"robot": "94a3b8", "dino": "22c55e", "fox": "ea580c", "panda": "f8fafc", "frog": "4ade80",
}

static func default_look() -> Dictionary:
	return {
		"head": "human", "hat": "cap", "glasses": false,
		"skin": Color("f2c6a0"), "shirt": Color("3b82f6"), "pants": Color("1f2937"),
		"shoes": Color("ef4444"), "hat_color": Color("ef4444"),
	}

static func random_look(rng: RandomNumberGenerator) -> Dictionary:
	var h: String = HEADS[rng.randi() % HEADS.size()][0]
	var pal := ["ef4444", "3b82f6", "22c55e", "a855f7", "f59e0b", "ec4899", "14b8a6", "f97316", "64748b", "eab308"]
	return {
		"head": h, "hat": HATS[rng.randi() % HATS.size()][0], "glasses": rng.randf() < 0.3,
		"skin": Color(HEAD_COLORS[h]), "shirt": Color(pal[rng.randi() % pal.size()]),
		"pants": Color(pal[rng.randi() % pal.size()]).darkened(0.5),
		"shoes": Color(pal[rng.randi() % pal.size()]), "hat_color": Color(pal[rng.randi() % pal.size()]),
	}

static var _mats := {}

static func mat(c: Color, emissive := false) -> StandardMaterial3D:
	var key := "%s%s" % [c.to_html(), emissive]
	if _mats.has(key):
		return _mats[key]
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.roughness = 0.65
	if emissive:
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = 1.5
	_mats[key] = m
	return m

static func part(parent: Node3D, mesh: Mesh, c: Color, pos: Vector3, rot := Vector3.ZERO, emissive := false) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat(c, emissive)
	mi.position = pos
	mi.rotation = rot
	parent.add_child(mi)
	return mi

static func box(parent: Node3D, size: Vector3, c: Color, pos: Vector3, rot := Vector3.ZERO, emissive := false) -> MeshInstance3D:
	var m := BoxMesh.new()
	m.size = size
	return part(parent, m, c, pos, rot, emissive)

static func sphere(parent: Node3D, r: float, c: Color, pos: Vector3, scl := Vector3.ONE) -> MeshInstance3D:
	var m := SphereMesh.new()
	m.radius = r
	m.height = r * 2.0
	m.radial_segments = 16
	m.rings = 8
	var mi := part(parent, m, c, pos)
	mi.scale = scl
	return mi

static func cone(parent: Node3D, r: float, h: float, c: Color, pos: Vector3, rot := Vector3.ZERO, seg := 12) -> MeshInstance3D:
	var m := CylinderMesh.new()
	m.top_radius = 0.0
	m.bottom_radius = r
	m.height = h
	m.radial_segments = seg
	return part(parent, m, c, pos, rot)

static func cyl(parent: Node3D, r: float, h: float, c: Color, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var m := CylinderMesh.new()
	m.top_radius = r
	m.bottom_radius = r
	m.height = h
	m.radial_segments = 14
	return part(parent, m, c, pos, rot)

static func build(look: Dictionary) -> Node3D:
	var root := Node3D.new()
	var shirt: Color = look.shirt
	var skin: Color = look.skin
	# picioare
	for s in [-1, 1]:
		var leg := Node3D.new()
		leg.name = "LegL" if s < 0 else "LegR"
		leg.position = Vector3(0.15 * s, 0.8, 0)
		root.add_child(leg)
		box(leg, Vector3(0.24, 0.7, 0.26), look.pants, Vector3(0, -0.35, 0))
		box(leg, Vector3(0.26, 0.14, 0.36), look.shoes, Vector3(0, -0.75, -0.04))
	# trunchi
	box(root, Vector3(0.64, 0.72, 0.36), shirt, Vector3(0, 1.16, 0))
	box(root, Vector3(0.66, 0.1, 0.38), shirt.darkened(0.25), Vector3(0, 0.84, 0))
	# brate (pozitie de tragere)
	for s in [-1, 1]:
		var arm := Node3D.new()
		arm.name = "ArmL" if s < 0 else "ArmR"
		arm.position = Vector3(0.43 * s, 1.44, 0)
		arm.rotation.x = PI / 2
		root.add_child(arm)
		box(arm, Vector3(0.2, 0.46, 0.2), shirt, Vector3(0, -0.23, 0))
		box(arm, Vector3(0.18, 0.22, 0.18), skin, Vector3(0, -0.57, 0))
	var hold := Node3D.new()
	hold.name = "Hold"
	hold.position = Vector3(0, -0.62, 0)
	hold.rotation.x = -PI / 2
	root.get_node("ArmR").add_child(hold)
	# cap
	var head := Node3D.new()
	head.name = "Head"
	head.position = Vector3(0, 1.52, 0)
	root.add_child(head)
	_head(head, look)
	_hat(head, look)
	if look.glasses and look.head != "robot":
		box(head, Vector3(0.14, 0.1, 0.03), Color("0f172a"), Vector3(-0.12, 0.3, -0.27))
		box(head, Vector3(0.14, 0.1, 0.03), Color("0f172a"), Vector3(0.12, 0.3, -0.27))
		box(head, Vector3(0.1, 0.02, 0.03), Color("0f172a"), Vector3(0, 0.31, -0.27))
	return root

static func _eyes(h: Node3D, y := 0.32, z := -0.23, x := 0.11, r := 0.04) -> void:
	for s in [-1, 1]:
		sphere(h, r, Color.WHITE, Vector3(x * s, y, z))
		sphere(h, r * 0.55, Color("0f172a"), Vector3(x * s, y, z - r * 0.6))

static func _head(h: Node3D, look: Dictionary) -> void:
	var c: Color = look.skin
	var dark := c.darkened(0.35)
	var light := c.lightened(0.5)
	var pink := Color("f9a8d4")
	var black := Color("111827")
	match look.head:
		"cat":
			sphere(h, 0.27, c, Vector3(0, 0.28, 0))
			for s in [-1, 1]:
				cone(h, 0.09, 0.2, c, Vector3(0.15 * s, 0.53, 0), Vector3(0, 0, -0.25 * s), 4)
			_eyes(h)
			sphere(h, 0.035, pink, Vector3(0, 0.25, -0.27))
		"dog":
			sphere(h, 0.27, c, Vector3(0, 0.28, 0))
			box(h, Vector3(0.2, 0.15, 0.2), light, Vector3(0, 0.2, -0.26))
			sphere(h, 0.04, black, Vector3(0, 0.25, -0.37))
			for s in [-1, 1]:
				box(h, Vector3(0.09, 0.28, 0.16), dark, Vector3(0.27 * s, 0.32, 0), Vector3(0, 0, 0.2 * s))
			_eyes(h, 0.34)
		"bear":
			sphere(h, 0.28, c, Vector3(0, 0.28, 0))
			for s in [-1, 1]:
				sphere(h, 0.09, c, Vector3(0.2 * s, 0.5, 0))
			sphere(h, 0.11, light, Vector3(0, 0.2, -0.2), Vector3(1, 0.8, 0.8))
			sphere(h, 0.04, black, Vector3(0, 0.24, -0.3))
			_eyes(h, 0.34)
		"rabbit":
			sphere(h, 0.26, c, Vector3(0, 0.28, 0))
			for s in [-1, 1]:
				box(h, Vector3(0.1, 0.42, 0.06), c, Vector3(0.11 * s, 0.7, 0.02))
				box(h, Vector3(0.05, 0.3, 0.02), pink, Vector3(0.11 * s, 0.7, -0.015))
			_eyes(h)
			sphere(h, 0.035, pink, Vector3(0, 0.25, -0.26))
		"robot":
			box(h, Vector3(0.46, 0.42, 0.42), c, Vector3(0, 0.27, 0))
			box(h, Vector3(0.36, 0.14, 0.04), Color("0f172a"), Vector3(0, 0.3, -0.2))
			for s in [-1, 1]:
				box(h, Vector3(0.1, 0.07, 0.03), Color("22d3ee"), Vector3(0.09 * s, 0.3, -0.225), Vector3.ZERO, true)
			box(h, Vector3(0.2, 0.05, 0.03), dark, Vector3(0, 0.14, -0.215))
			cyl(h, 0.012, 0.18, dark, Vector3(0, 0.57, 0))
			sphere(h, 0.04, Color("ef4444"), Vector3(0, 0.68, 0))
		"dino":
			box(h, Vector3(0.38, 0.36, 0.5), c, Vector3(0, 0.27, -0.06))
			box(h, Vector3(0.3, 0.12, 0.2), c.lightened(0.15), Vector3(0, 0.15, -0.32))
			for i in 3:
				cone(h, 0.05, 0.12, c.darkened(0.3), Vector3(0, 0.5, 0.05 + i * 0.1), Vector3.ZERO, 4)
			for s in [-1, 1]:
				sphere(h, 0.05, Color.WHITE, Vector3(0.2 * s, 0.38, -0.12))
				sphere(h, 0.025, black, Vector3(0.235 * s, 0.38, -0.12))
				sphere(h, 0.015, black, Vector3(0.06 * s, 0.2, -0.42))
		"fox":
			sphere(h, 0.26, c, Vector3(0, 0.28, 0))
			for s in [-1, 1]:
				cone(h, 0.09, 0.24, c, Vector3(0.15 * s, 0.55, 0.02), Vector3(0, 0, -0.2 * s), 4)
				sphere(h, 0.1, Color.WHITE, Vector3(0.12 * s, 0.2, -0.2), Vector3(1, 0.7, 0.8))
			cone(h, 0.1, 0.28, c, Vector3(0, 0.22, -0.3), Vector3(-PI / 2, 0, 0), 6)
			sphere(h, 0.035, black, Vector3(0, 0.22, -0.45))
			_eyes(h, 0.35)
		"panda":
			sphere(h, 0.28, c, Vector3(0, 0.28, 0))
			for s in [-1, 1]:
				sphere(h, 0.09, black, Vector3(0.2 * s, 0.5, 0))
				sphere(h, 0.07, black, Vector3(0.11 * s, 0.33, -0.22), Vector3(1, 1.3, 0.5))
				sphere(h, 0.03, Color.WHITE, Vector3(0.11 * s, 0.33, -0.25))
			sphere(h, 0.04, black, Vector3(0, 0.23, -0.27))
		"frog":
			sphere(h, 0.3, c, Vector3(0, 0.25, 0), Vector3(1.1, 0.8, 0.95))
			for s in [-1, 1]:
				sphere(h, 0.09, c, Vector3(0.14 * s, 0.5, -0.1))
				sphere(h, 0.055, Color.WHITE, Vector3(0.14 * s, 0.52, -0.17))
				sphere(h, 0.03, black, Vector3(0.14 * s, 0.52, -0.21))
			box(h, Vector3(0.3, 0.025, 0.03), dark, Vector3(0, 0.15, -0.27))
		_:
			box(h, Vector3(0.44, 0.44, 0.44), c, Vector3(0, 0.27, 0))
			_eyes(h, 0.31, -0.23, 0.1, 0.045)
			box(h, Vector3(0.14, 0.03, 0.02), dark, Vector3(0, 0.15, -0.225))

static func _hat(h: Node3D, look: Dictionary) -> void:
	var c: Color = look.hat_color
	var top := 0.52
	if look.head == "rabbit" or look.head == "cat" or look.head == "fox":
		top = 0.5
	match look.hat:
		"cap":
			cyl(h, 0.26, 0.12, c, Vector3(0, top, 0))
			box(h, Vector3(0.3, 0.03, 0.22), c.darkened(0.2), Vector3(0, top - 0.03, -0.3))
		"crown":
			cyl(h, 0.2, 0.14, Color("fbbf24"), Vector3(0, top + 0.05, 0))
			for i in 5:
				var a := TAU * i / 5.0
				cone(h, 0.04, 0.1, Color("fbbf24"), Vector3(cos(a) * 0.17, top + 0.17, sin(a) * 0.17), Vector3.ZERO, 4)
			sphere(h, 0.035, c, Vector3(0, top + 0.05, -0.2))
		"wizard":
			cyl(h, 0.36, 0.02, c, Vector3(0, top - 0.02, 0))
			cone(h, 0.23, 0.55, c, Vector3(0, top + 0.27, 0), Vector3.ZERO, 14)
			sphere(h, 0.04, Color("fde047"), Vector3(0, top + 0.56, 0))
		"helmet":
			sphere(h, 0.3, c, Vector3(0, top - 0.1, 0), Vector3(1, 0.75, 1.05))
			box(h, Vector3(0.34, 0.04, 0.05), c.darkened(0.3), Vector3(0, top - 0.2, -0.28))
		"headphones":
			for s in [-1, 1]:
				cyl(h, 0.1, 0.08, c, Vector3(0.29 * s, 0.3, 0), Vector3(0, 0, PI / 2))
				box(h, Vector3(0.04, 0.3, 0.06), c.darkened(0.3), Vector3(0.28 * s, 0.45, 0))
			box(h, Vector3(0.6, 0.04, 0.06), c.darkened(0.3), Vector3(0, top + 0.1, 0))
		"cowboy":
			cyl(h, 0.42, 0.03, c, Vector3(0, top - 0.02, 0))
			cyl(h, 0.2, 0.2, c, Vector3(0, top + 0.09, 0))
			cyl(h, 0.205, 0.04, c.darkened(0.4), Vector3(0, top + 0.03, 0))
		"party":
			cone(h, 0.16, 0.38, c, Vector3(0, top + 0.17, 0), Vector3(0.1, 0, 0), 10)
			sphere(h, 0.05, Color("fde047"), Vector3(0, top + 0.38, 0.03))

static func attach_weapon(model: Node3D, w: Dictionary) -> Node3D:
	var hold: Node3D = model.get_node("ArmR/Hold")
	for ch in hold.get_children():
		ch.queue_free()
	var wm := Weapons.build_model(w)
	hold.add_child(wm)
	return wm
