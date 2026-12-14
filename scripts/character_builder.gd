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
const HAIRS := [
	["short", "Scurt", "Short"], ["long", "Lung", "Long"], ["spiky", "Țepos", "Spiky"], ["bald", "Chel", "Bald"], ["pony", "Coadă", "Ponytail"],
]
const CIVILIANS := ["Casual_Male", "Casual2_Male", "Casual3_Male", "Suit_Male", "Worker_Male", "Soldier_Male", "Casual_Female", "Casual2_Female", "Casual3_Female", "Suit_Female", "Worker_Female", "Soldier_Female", "OldClassy_Male", "OldClassy_Female", "Kimono_Female", "Chef_Female", "Cowboy_Female", "Doctor_Male_Old"]
const BODIES := [
	["Casual_Male", "Băiat casual 1", "Casual boy 1"], ["Casual2_Male", "Băiat casual 2", "Casual boy 2"], ["Casual3_Male", "Băiat casual 3", "Casual boy 3"],
	["Suit_Male", "Domn în costum", "Man in suit"], ["Worker_Male", "Muncitor", "Worker"], ["Soldier_Male", "Soldat", "Soldier"],
	["Casual_Female", "Fată casual 1", "Casual girl 1"], ["Casual2_Female", "Fată casual 2", "Casual girl 2"], ["Casual3_Female", "Fată casual 3", "Casual girl 3"],
	["Suit_Female", "Doamnă în costum", "Woman in suit"], ["Worker_Female", "Muncitoare", "Worker (f)"], ["Soldier_Female", "Soldat (f)", "Soldier (f)"],
	["Doctor_Male_Young", "Doctor", "Doctor"], ["Doctor_Female_Young", "Doctoriță", "Doctor (f)"], ["Chef_Male", "Bucătar", "Chef"],
	["Cowboy_Male", "Cowboy", "Cowboy"], ["Ninja_Male", "Ninja", "Ninja"], ["Pirate_Male", "Pirat", "Pirate"],
	["Viking_Male", "Viking", "Viking"], ["Knight_Male", "Cavaler", "Knight"],
	["Wizard", "Vrăjitor", "Wizard"], ["Witch", "Vrăjitoare", "Witch"], ["Elf", "Elf", "Elf"],
	["Goblin_Male", "Goblin", "Goblin"], ["Goblin_Female", "Goblin (f)", "Goblin (f)"], ["Knight_Golden_Male", "Cavaler de aur", "Golden knight"],
	["Knight_Golden_Female", "Cavaleriță de aur", "Golden knight (f)"], ["Viking_Female", "Vikingă", "Viking (f)"], ["Pirate_Female", "Pirată", "Pirate (f)"],
	["Ninja_Female", "Ninja (f)", "Ninja (f)"], ["Ninja_Sand", "Ninja de nisip", "Sand ninja"], ["Cowboy_Female", "Cowgirl", "Cowgirl"],
	["Kimono_Male", "Samurai în kimono", "Kimono samurai"], ["Kimono_Female", "Kimono (f)", "Kimono (f)"], ["OldClassy_Male", "Bunic elegant", "Classy grandpa"],
	["OldClassy_Female", "Bunică elegantă", "Classy grandma"], ["Doctor_Male_Old", "Doctor bătrân", "Old doctor"], ["Chef_Female", "Bucătăreasă", "Chef (f)"],
	["BlueSoldier_Male", "Soldat albastru", "Blue soldier"], ["BlueSoldier_Female", "Soldat albastru (f)", "Blue soldier (f)"],
	["Pug", "Cățel Pug (costum)", "Pug (costume)"], ["Zombie_Male", "Costum de zombi", "Zombie costume"], ["Zombie_Female", "Costum de zombi (f)", "Zombie costume (f)"],
	["classic", "Clasic (cuburi, pentru capete de animale)", "Classic (blocks, for animal heads)"],
]
const LEGACY := {"m0": "Casual_Male", "m1": "Casual2_Male", "m2": "Casual3_Male", "m3": "Suit_Male", "m4": "Worker_Male", "m5": "Soldier_Male", "f0": "Casual_Female", "f1": "Casual2_Female", "f2": "Casual3_Female", "f3": "Suit_Female", "f4": "Worker_Female", "f5": "Soldier_Female"}

static func model_height(n: Node3D) -> float:
	var lo := 1e9
	var hi := -1e9
	for m in n.find_children("*", "MeshInstance3D", true, false):
		var xf := Transform3D.IDENTITY
		var cur: Node = m
		while cur != null and cur != n:
			if cur is Node3D:
				xf = (cur as Node3D).transform * xf
			cur = cur.get_parent()
		var bb: AABB = xf * m.get_aabb()
		lo = minf(lo, bb.position.y)
		hi = maxf(hi, bb.end.y)
	return maxf(hi - lo, 0.01)

static func tint(n: Node, cols: Dictionary) -> void:
	# cols: nume material (Skin, Shirt, Pants, Hair, Belt) -> Color
	for mi in n.find_children("*", "MeshInstance3D", true, false):
		var msh: Mesh = mi.mesh
		if msh == null:
			continue
		for i in msh.get_surface_count():
			var m: Material = mi.get_active_material(i)
			if m is BaseMaterial3D and cols.has(m.resource_name):
				var d: BaseMaterial3D = m.duplicate()
				d.albedo_color = cols[m.resource_name]
				mi.set_surface_override_material(i, d)

const ANIMALS := {"Deer": 1.7, "Husky": 0.75, "ShibaInu": 0.6, "Fox": 0.55, "Wolf": 0.85, "Horse": 1.9, "Cow": 1.4, "Bull": 1.45, "Alpaca": 1.6, "Donkey": 1.3}

static func load_animal(name: String, height := -1.0) -> Node3D:
	var ps = load("res://assets/animals/%s.gltf" % name)
	if ps == null:
		return null
	var n: Node3D = ps.instantiate()
	var h: float = height if height > 0.0 else ANIMALS.get(name, 1.0)
	n.scale = Vector3.ONE * (h / model_height(n))
	n.rotation.y = PI
	var ap := n.find_child("AnimationPlayer", true, false)
	if ap is AnimationPlayer:
		var lib := (ap as AnimationPlayer).get_animation_library("")
		for an in ["Walk", "Gallop", "Idle"]:
			if lib.has_animation(an):
				lib.get_animation(an).loop_mode = Animation.LOOP_LINEAR
		for pair in [["Walk", "walk"], ["Gallop", "run"], ["Idle", "idle"], ["Death", "die"]]:
			if lib.has_animation(pair[0]) and not lib.has_animation(pair[1]):
				lib.add_animation(pair[1], lib.get_animation(pair[0]).duplicate())
	return n

static func alias_anims(ap: AnimationPlayer) -> void:
	var lib := ap.get_animation_library("")
	if lib == null:
		return
	for an in ["Walk", "Run", "Idle"]:
		if lib.has_animation(an):
			lib.get_animation(an).loop_mode = Animation.LOOP_LINEAR
	for pair in [["Walk", "walk"], ["Run", "sprint"], ["Idle", "idle"], ["Death", "die"], ["Idle", "holding-both"]]:
		if lib.has_animation(pair[0]) and not lib.has_animation(pair[1]):
			lib.add_animation(pair[1], lib.get_animation(pair[0]).duplicate())
const SKINS := ["f2c6a0", "e0ac7e", "c68642", "8d5524", "ffdbb4", "a86b3c"]
const HAIR_COLS := ["2b1b10", "5a3825", "111111", "c9a14a", "8a3b12", "d8d8d8"]
const HEAD_COLORS := {
	"human": "f2c6a0", "cat": "f59e0b", "dog": "c08457", "bear": "7c4a21", "rabbit": "e5e7eb",
	"robot": "94a3b8", "dino": "22c55e", "fox": "ea580c", "panda": "f8fafc", "frog": "4ade80",
}

static func default_look() -> Dictionary:
	return {
		"head": "human", "hat": "cap", "glasses": false,
		"skin": Color("f2c6a0"), "shirt": Color("3b82f6"), "pants": Color("1f2937"),
		"shoes": Color("ef4444"), "hat_color": Color("ef4444"),
		"hair": "short", "hair_color": Color("5a3825"),
	}

static func random_look(rng: RandomNumberGenerator) -> Dictionary:
	var h: String = HEADS[rng.randi() % HEADS.size()][0]
	var pal := ["ef4444", "3b82f6", "22c55e", "a855f7", "f59e0b", "ec4899", "14b8a6", "f97316", "64748b", "eab308"]
	return {
		"body": CIVILIANS[rng.randi() % CIVILIANS.size()],
		"head": h, "hat": HATS[rng.randi() % HATS.size()][0], "glasses": rng.randf() < 0.3,
		"skin": Color(SKINS[rng.randi() % SKINS.size()]) if h == "human" else Color(HEAD_COLORS[h]),
		"hair": HAIRS[rng.randi() % HAIRS.size()][0], "hair_color": Color(HAIR_COLS[rng.randi() % HAIR_COLS.size()]),
		"shirt": Color(pal[rng.randi() % pal.size()]),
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

static func capsule(parent: Node3D, r: float, h: float, c: Color, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var m := CapsuleMesh.new()
	m.radius = r
	m.height = h
	m.radial_segments = 12
	m.rings = 4
	return part(parent, m, c, pos, rot)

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
	var pants: Color = look.pants
	var shoes: Color = look.shoes
	var sole := Color("e5e7eb")
	# picioare
	for s in [-1, 1]:
		var leg := Node3D.new()
		leg.name = "LegL" if s < 0 else "LegR"
		leg.position = Vector3(0.15 * s, 0.82, 0)
		root.add_child(leg)
		capsule(leg, 0.125, 0.74, pants, Vector3(0, -0.36, 0))
		box(leg, Vector3(0.27, 0.05, 0.27), pants.darkened(0.2), Vector3(0, -0.66, 0))
		box(leg, Vector3(0.25, 0.14, 0.38), shoes, Vector3(0, -0.74, -0.05))
		sphere(leg, 0.125, shoes, Vector3(0, -0.72, -0.2), Vector3(1, 0.8, 0.9))
		box(leg, Vector3(0.27, 0.04, 0.44), sole, Vector3(0, -0.815, -0.06))
	# sold si trunchi
	box(root, Vector3(0.58, 0.28, 0.34), pants, Vector3(0, 0.9, 0))
	box(root, Vector3(0.6, 0.06, 0.36), Color("1f1a17"), Vector3(0, 1.04, 0))
	box(root, Vector3(0.1, 0.07, 0.02), Color("fbbf24"), Vector3(0, 1.04, -0.185))
	capsule(root, 0.21, 0.62, shirt, Vector3(0, 1.25, 0), Vector3.ZERO).scale = Vector3(1.4, 1.0, 0.95)
	box(root, Vector3(0.62, 0.1, 0.32), shirt.darkened(0.12), Vector3(0, 1.12, 0))
	box(root, Vector3(0.14, 0.34, 0.02), shirt.lightened(0.25), Vector3(0, 1.3, -0.172))
	# gat
	cyl(root, 0.07, 0.14, skin.darkened(0.08), Vector3(0, 1.55, 0))
	# guler
	box(root, Vector3(0.26, 0.05, 0.2), shirt.lightened(0.3), Vector3(0, 1.55, 0))
	# brate (pozitie de tragere)
	for s in [-1, 1]:
		var arm := Node3D.new()
		arm.name = "ArmL" if s < 0 else "ArmR"
		arm.position = Vector3(0.4 * s, 1.44, 0)
		arm.rotation.x = PI / 2
		root.add_child(arm)
		sphere(arm, 0.115, shirt, Vector3.ZERO)
		capsule(arm, 0.095, 0.4, shirt, Vector3(0, -0.2, 0))
		capsule(arm, 0.075, 0.36, skin, Vector3(0, -0.46, 0))
		sphere(arm, 0.085, skin, Vector3(0, -0.66, 0))
	var hold := Node3D.new()
	hold.name = "Hold"
	hold.position = Vector3(0, -0.66, 0)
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
	var body: String = look.get("body", "m0")
	if look.head == "human" and body != "classic":
		_apply_kenney(root, body, look)
	return root

static func _apply_kenney(root: Node3D, body: String, look := {}) -> void:
	if LEGACY.has(body):
		body = LEGACY[body]
	var ps = load("res://assets/characters/%s.gltf" % body)
	if ps == null:
		return
	var hold: Node = root.get_node("ArmR/Hold")
	for m in root.find_children("*", "MeshInstance3D", true, false):
		if not hold.is_ancestor_of(m):
			m.visible = false
	var n: Node3D = ps.instantiate()
	n.scale = Vector3.ONE * (1.75 / model_height(n))
	n.rotation.y = PI
	n.name = "KModel"
	root.add_child(n)
	if look.has("skin"):
		var skin: Color = look.skin
		var tcols := {"Skin": skin, "Shirt": look.get("shirt", Color("3b82f6")), "Pants": look.get("pants", Color("1f2937")), "Hair": look.get("hair_color", Color("5a3825")), "Shoes": look.get("shoes", Color("ef4444"))}
		if body.begins_with("Zombie") or body.begins_with("Goblin") or body == "Pug":
			tcols.erase("Skin")
		tint(n, tcols)
	var ap := n.find_child("AnimationPlayer", true, false)
	if ap is AnimationPlayer:
		alias_anims(ap)
		root.set_meta("kanim", ap)
		if ap.has_animation("holding-both"):
			ap.play("holding-both")
			root.set_meta("kcur", "holding-both")

static func kenney_anim(model: Node3D, speed: float, sprint: bool) -> void:
	if not model.has_meta("kanim"):
		return
	var ap: AnimationPlayer = model.get_meta("kanim")
	var want := "holding-both"
	if speed > 5.5 or (speed > 1.0 and sprint):
		want = "sprint"
	elif speed > 0.5:
		want = "walk"
	if model.get_meta("kcur", "") != want and ap.has_animation(want):
		model.set_meta("kcur", want)
		ap.play(want, 0.15)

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
			var hc: Color = look.get("hair_color", Color("5a3825"))
			sphere(h, 0.235, c, Vector3(0, 0.29, 0), Vector3(0.95, 1.1, 1.0))
			sphere(h, 0.17, c, Vector3(0, 0.17, -0.07), Vector3(1.0, 0.85, 0.9))
			for s in [-1, 1]:
				sphere(h, 0.05, c, Vector3(0.23 * s, 0.28, 0), Vector3(0.5, 1, 0.8))
				# ochi: alb + iris + pupila
				sphere(h, 0.045, Color.WHITE, Vector3(0.095 * s, 0.31, -0.205), Vector3(1.1, 0.8, 0.5))
				sphere(h, 0.026, Color("3b2a1a"), Vector3(0.095 * s, 0.31, -0.225), Vector3(1, 1, 0.5))
				sphere(h, 0.012, black, Vector3(0.095 * s, 0.31, -0.232))
				box(h, Vector3(0.1, 0.022, 0.03), hc.darkened(0.1), Vector3(0.095 * s, 0.375, -0.21), Vector3(0, 0, -0.12 * s))
			sphere(h, 0.04, c.darkened(0.06), Vector3(0, 0.24, -0.245), Vector3(0.8, 1, 1))
			box(h, Vector3(0.12, 0.022, 0.02), Color("a8453d").lerp(c, 0.3), Vector3(0, 0.145, -0.215))
			match look.get("hair", "short"):
				"short":
					sphere(h, 0.25, hc, Vector3(0, 0.34, 0.03), Vector3(0.98, 0.95, 1.0))
					box(h, Vector3(0.38, 0.06, 0.05), hc, Vector3(0, 0.44, -0.19))
				"long":
					sphere(h, 0.25, hc, Vector3(0, 0.34, 0.03), Vector3(0.98, 0.95, 1.0))
					box(h, Vector3(0.5, 0.5, 0.1), hc, Vector3(0, 0.1, 0.19))
					for s in [-1, 1]:
						box(h, Vector3(0.06, 0.42, 0.2), hc, Vector3(0.24 * s, 0.12, 0.04))
				"spiky":
					sphere(h, 0.24, hc, Vector3(0, 0.34, 0.03), Vector3(0.98, 0.8, 1.0))
					for i in 7:
						var a := TAU * i / 7.0
						cone(h, 0.06, 0.18, hc, Vector3(cos(a) * 0.14, 0.52, sin(a) * 0.14), Vector3(sin(a) * 0.4, 0, -cos(a) * 0.4), 4)
				"pony":
					sphere(h, 0.25, hc, Vector3(0, 0.34, 0.03), Vector3(0.98, 0.95, 1.0))
					capsule(h, 0.06, 0.36, hc, Vector3(0, 0.2, 0.28), Vector3(0.3, 0, 0))
				_:
					pass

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
