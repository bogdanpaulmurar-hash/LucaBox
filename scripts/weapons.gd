class_name Weapons
# Arme (date). Muniție nelimitată: se reîncarcă mereu. Ușor de extins.
# kind: bullet | laser | rocket | arrow | frost

const LIST := [
	{"id": "pistol", "name": ["Pistol Rapid", "Quick Pistol"], "dmg": 18.0, "rate": 4.0, "mag": 12, "reload": 1.0, "spread": 0.012, "pellets": 1, "range": 90.0, "kind": "bullet", "auto": false, "color": Color("94a3b8"), "len": 0.3, "sfx": "pistol", "zoom": 1.3},
	{"id": "smg", "name": ["Mitralieră Mică", "Mini SMG"], "dmg": 9.0, "rate": 14.0, "mag": 30, "reload": 1.4, "spread": 0.03, "pellets": 1, "range": 70.0, "kind": "bullet", "auto": true, "color": Color("475569"), "len": 0.5, "sfx": "pistol", "zoom": 1.3},
	{"id": "rifle", "name": ["Pușcă de Asalt", "Assault Rifle"], "dmg": 14.0, "rate": 9.0, "mag": 30, "reload": 1.8, "spread": 0.015, "pellets": 1, "range": 110.0, "kind": "bullet", "auto": true, "color": Color("3f6212"), "len": 0.75, "sfx": "rifle", "zoom": 2.5, "scope": true},
	{"id": "shotgun", "name": ["Pușcă cu Alice", "Scatter Gun"], "dmg": 9.0, "rate": 1.2, "mag": 6, "reload": 2.0, "spread": 0.07, "pellets": 8, "range": 35.0, "kind": "bullet", "auto": false, "color": Color("78350f"), "len": 0.8, "sfx": "heavy", "zoom": 1.2},
	{"id": "sniper", "name": ["Pușcă de Lunetist", "Sniper Rifle"], "dmg": 70.0, "rate": 0.8, "mag": 5, "reload": 2.5, "spread": 0.001, "pellets": 1, "range": 220.0, "kind": "bullet", "auto": false, "color": Color("1e293b"), "len": 1.0, "sfx": "heavy", "zoom": 6.0, "scope": true},
	{"id": "revolver", "name": ["Revolver Auriu", "Golden Revolver"], "dmg": 40.0, "rate": 1.8, "mag": 6, "reload": 2.2, "spread": 0.006, "pellets": 1, "range": 100.0, "kind": "bullet", "auto": false, "color": Color("f59e0b"), "len": 0.35, "sfx": "heavy", "zoom": 1.4},
	{"id": "laser", "name": ["Blaster Laser", "Laser Blaster"], "dmg": 11.0, "rate": 8.0, "mag": 40, "reload": 1.8, "spread": 0.01, "pellets": 1, "range": 120.0, "kind": "laser", "auto": true, "color": Color("06b6d4"), "len": 0.55, "sfx": "laser", "zoom": 1.5},
	{"id": "rocket", "name": ["Lansator de Rachete", "Rocket Launcher"], "dmg": 75.0, "rate": 0.8, "mag": 3, "reload": 2.8, "spread": 0.004, "pellets": 1, "range": 120.0, "kind": "rocket", "auto": false, "color": Color("b91c1c"), "len": 0.95, "sfx": "boom", "zoom": 1.3, "splash": 5.0},
	{"id": "minigun", "name": ["Minigun", "Minigun"], "dmg": 6.0, "rate": 25.0, "mag": 100, "reload": 3.0, "spread": 0.05, "pellets": 1, "range": 80.0, "kind": "bullet", "auto": true, "color": Color("52525b"), "len": 0.85, "sfx": "rifle", "zoom": 1.2},
	{"id": "bow", "name": ["Arc cu Săgeți", "Hunter Bow"], "dmg": 45.0, "rate": 1.2, "mag": 1, "reload": 0.8, "spread": 0.003, "pellets": 1, "range": 90.0, "kind": "arrow", "auto": false, "color": Color("92400e"), "len": 0.6, "sfx": "hit", "zoom": 1.6},
	{"id": "frost", "name": ["Pușca de Gheață", "Frost Gun"], "dmg": 12.0, "rate": 6.0, "mag": 30, "reload": 1.6, "spread": 0.02, "pellets": 1, "range": 70.0, "kind": "frost", "auto": true, "color": Color("7dd3fc"), "len": 0.6, "sfx": "laser", "zoom": 1.4},
	{"id": "ak", "name": ["Kalașnikov", "AK Rifle"], "dmg": 20.0, "rate": 8.0, "mag": 30, "reload": 2.0, "spread": 0.02, "pellets": 1, "range": 110.0, "kind": "bullet", "auto": true, "color": Color("57534e"), "len": 0.8, "sfx": "rifle", "zoom": 2.2},
	{"id": "dmr", "name": ["Pușcă de Elită", "Marksman Rifle"], "dmg": 45.0, "rate": 2.5, "mag": 10, "reload": 2.2, "spread": 0.003, "pellets": 1, "range": 180.0, "kind": "bullet", "auto": false, "color": Color("166534"), "len": 0.95, "sfx": "heavy", "zoom": 4.0, "scope": true},
	{"id": "plasma", "name": ["Pușcă cu Plasmă", "Plasma Rifle"], "dmg": 24.0, "rate": 5.0, "mag": 30, "reload": 2.0, "spread": 0.012, "pellets": 1, "range": 130.0, "kind": "laser", "auto": true, "color": Color("a855f7"), "len": 0.7, "sfx": "laser", "zoom": 1.8},
	{"id": "railgun", "name": ["Railgun", "Railgun"], "dmg": 140.0, "rate": 0.6, "mag": 3, "reload": 3.0, "spread": 0.0, "pellets": 1, "range": 260.0, "kind": "laser", "auto": false, "color": Color("0ea5e9"), "len": 1.0, "sfx": "laser", "zoom": 5.0, "scope": true},
	{"id": "rocket2", "name": ["Lansator Dublu", "Twin Rocket Launcher"], "dmg": 60.0, "rate": 1.6, "mag": 6, "reload": 3.0, "spread": 0.01, "pellets": 1, "range": 130.0, "kind": "rocket", "auto": false, "color": Color("9a3412"), "len": 1.0, "sfx": "boom", "zoom": 1.3, "splash": 6.0},
	{"id": "rpg", "name": ["RPG Rapid", "Rapid RPG"], "dmg": 45.0, "rate": 2.6, "mag": 8, "reload": 2.6, "spread": 0.02, "pellets": 1, "range": 110.0, "kind": "rocket", "auto": true, "color": Color("78716c"), "len": 0.9, "sfx": "boom", "zoom": 1.3, "splash": 4.0},
	{"id": "bazooka", "name": ["Bazooka Uriașă", "Mega Bazooka"], "dmg": 160.0, "rate": 0.4, "mag": 1, "reload": 3.5, "spread": 0.002, "pellets": 1, "range": 150.0, "kind": "rocket", "auto": false, "color": Color("7f1d1d"), "len": 1.1, "sfx": "boom", "zoom": 1.3, "splash": 10.0},
	{"id": "sg2", "name": ["Pușcă Automată", "Auto Shotgun"], "dmg": 8.0, "rate": 4.0, "mag": 12, "reload": 2.4, "spread": 0.08, "pellets": 7, "range": 40.0, "kind": "bullet", "auto": true, "color": Color("92400e"), "len": 0.8, "sfx": "heavy", "zoom": 1.2},
	{"id": "fists", "name": ["Pumni (tasta 0)", "Fists (key 0)"], "dmg": 22.0, "rate": 3.0, "mag": 999, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 2.6, "kind": "melee", "auto": true, "color": Color("f2c6a0"), "len": 0.05, "sfx": "hit", "zoom": 1.0},
	{"id": "knife", "name": ["Cuțit", "Knife"], "dmg": 35.0, "rate": 2.2, "mag": 999, "reload": 0.1, "spread": 0.0, "pellets": 1, "range": 3.4, "kind": "melee", "auto": false, "color": Color("cbd5e1"), "len": 0.3, "sfx": "hit", "zoom": 1.0},
]

static func combat_count() -> int:
	return LIST.size() - 2

static func tracer_color(w: Dictionary) -> Color:
	match w.kind:
		"laser": return Color("22d3ee")
		"rocket": return Color("fb923c")
		"arrow": return Color("d6b370")
		"frost": return Color("bae6fd")
		_: return Color("fde68a")

const GUN_FILES := {"pistol": ["Pistol", 0.79], "smg": ["SMG", 1.14], "rifle": ["AK", 1.42], "ak": ["AK", 1.42], "shotgun": ["Shotgun", 1.55], "sg2": ["Shotgun", 1.55], "sniper": ["Sniper", 2.05], "dmr": ["Sniper", 2.05], "revolver": ["Revolver", 0.99], "rocket": ["RocketLauncher", 1.3], "rpg": ["RocketLauncher", 1.3]}

static func build_model(w: Dictionary) -> Node3D:
	# Teava pe -Z. Origine = mana.
	var root := Node3D.new()
	if GUN_FILES.has(w.id):
		var gf = load("res://assets/guns/%s.gltf" % GUN_FILES[w.id][0])
		if gf != null:
			var g: Node3D = gf.instantiate()
			g.rotation.y = -PI / 2
			g.scale = Vector3.ONE * (float(w.len) * 1.2 / GUN_FILES[w.id][1])
			root.add_child(g)
			var mk := Marker3D.new()
			mk.name = "Muzzle"
			mk.position = Vector3(0, 0.04, -float(w.len) * 1.05)
			root.add_child(mk)
			return root
	var col: Color = w.color
	var len: float = w.len
	var mat := StandardMaterial3D.new()
	mat.albedo_color = col
	mat.roughness = 0.5
	var dark := StandardMaterial3D.new()
	dark.albedo_color = col.darkened(0.5)
	var body := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(0.09, 0.12, len)
	body.mesh = bm
	body.material_override = mat
	body.position = Vector3(0, 0.02, -len * 0.4)
	root.add_child(body)
	var barrel := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.025
	cm.bottom_radius = 0.025
	cm.height = len * 0.5
	barrel.mesh = cm
	barrel.material_override = dark
	barrel.rotation.x = PI / 2
	barrel.position = Vector3(0, 0.04, -len * 0.8)
	root.add_child(barrel)
	var grip := MeshInstance3D.new()
	var gm := BoxMesh.new()
	gm.size = Vector3(0.07, 0.2, 0.08)
	grip.mesh = gm
	grip.material_override = dark
	grip.position = Vector3(0, -0.1, -0.02)
	grip.rotation.x = 0.2
	root.add_child(grip)
	if w.id in ["rifle", "sniper", "laser"]:
		var sc := MeshInstance3D.new()
		var sm := CylinderMesh.new()
		sm.top_radius = 0.03
		sm.bottom_radius = 0.03
		sm.height = 0.25
		sc.mesh = sm
		sc.material_override = dark
		sc.rotation.x = PI / 2
		sc.position = Vector3(0, 0.13, -len * 0.4)
		root.add_child(sc)
	if w.id in ["rocket", "rocket2", "rpg", "bazooka"]:
		bm.size = Vector3(0.16, 0.16, len)
	var m := Marker3D.new()
	m.name = "Muzzle"
	m.position = Vector3(0, 0.04, -len * 1.05)
	root.add_child(m)
	return root
