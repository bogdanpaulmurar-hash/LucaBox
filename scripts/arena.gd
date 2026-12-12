class_name Arena
extends Node3D
# Arena de lupta: teren, recuzite, boti, impuscaturi, intrebari-bonus.

signal request_menu
signal request_restart

const HALF := 32.0

const THEMES := {
	"city": {
		"name": ["Orașul Neon", "Neon City"], "desc": ["Clădiri înalte, noapte și lumini de neon", "Tall buildings, night and neon lights"],
		"floor_a": "4d5870", "floor_b": "56627c", "wall": "1e293b", "sky_top": "0b1026", "sky_hor": "3b2a6b", "ground": "11162a",
		"fog": "1a1740", "fog_d": 0.012, "sun": 0.35, "sun_col": "9fb4ff", "amb": 0.9, "accent": "06b6d4",
		"props": ["building", "building", "building", "crate", "wall", "crate"]},
	"paintball": {
		"name": ["Paintball", "Paintball"], "desc": ["Fără răni: pete de vopsea, baricade și rampe. 3 pete și ești marcat", "No injuries: paint splats, barricades and ramps. 3 splats and you are tagged"],
		"floor_a": "6b8f4e", "floor_b": "76a057", "wall": "7c5a2a", "sky_top": "3b82f6", "sky_hor": "dbeafe", "ground": "4d6b36",
		"fog": "dbeafe", "fog_d": 0.006, "sun": 1.1, "sun_col": "fff4d6", "amb": 1.0, "accent": "ec4899",
		"props": ["crate", "wall", "crate", "wall", "crate", "building"]},
	"jungle": {
		"name": ["Jungla Ascunsă", "Hidden Jungle"], "desc": ["Copaci uriași, ruine și stânci", "Giant trees, ruins and rocks"],
		"floor_a": "3f7a2f", "floor_b": "4a8c37", "wall": "365314", "sky_top": "3b82f6", "sky_hor": "bfe9c7", "ground": "2f5d27",
		"fog": "b7e4c0", "fog_d": 0.01, "sun": 1.1, "sun_col": "fff4d6", "amb": 1.0, "accent": "facc15",
		"props": ["tree", "tree", "tree", "rock", "ruin", "wall"]},
	"space": {
		"name": ["Stația Spațială", "Space Station"], "desc": ["Containere, piloni luminoși și stele", "Containers, glowing pillars and stars"],
		"floor_a": "3d4a66", "floor_b": "465575", "wall": "0f172a", "sky_top": "02030a", "sky_hor": "1b1038", "ground": "02030a",
		"fog": "151a3a", "fog_d": 0.004, "sun": 0.6, "sun_col": "c7d2fe", "amb": 0.8, "accent": "a855f7",
		"props": ["container", "container", "pillar", "pillar", "crate", "wall"]},
	"desert": {
		"name": ["Deșertul de Aur", "Golden Desert"], "desc": ["Piramide, cactuși și soare puternic", "Pyramids, cacti and a bright sun"],
		"floor_a": "e0c27a", "floor_b": "d9b66a", "wall": "a16207", "sky_top": "2563eb", "sky_hor": "fde7b0", "ground": "d9b66a",
		"fog": "f6dfa6", "fog_d": 0.008, "sun": 1.3, "sun_col": "fff1c2", "amb": 1.0, "accent": "ef4444",
		"props": ["pyramid", "cactus", "cactus", "rock", "wall", "crate"]},
	"snow": {
		"name": ["Valea de Zăpadă", "Snowy Valley"], "desc": ["Brazi, ghețari și oameni de zăpadă", "Pines, ice blocks and snowmen"],
		"floor_a": "e8f1f8", "floor_b": "d5e4ef", "wall": "7aa2c0", "sky_top": "5b9bd5", "sky_hor": "dff1ff", "ground": "d5e4ef",
		"fog": "e1f0fb", "fog_d": 0.012, "sun": 1.0, "sun_col": "ffffff", "amb": 1.1, "accent": "38bdf8",
		"props": ["pine", "pine", "pine", "ice", "snowman", "rock"]},
	"candy": {
		"name": ["Țara Bomboanelor", "Candy Land"], "desc": ["Acadele uriașe, prăjituri și culori vesele", "Giant lollipops, cupcakes and bright colors"],
		"floor_a": "fbcfe8", "floor_b": "f9a8d4", "wall": "c026d3", "sky_top": "a78bfa", "sky_hor": "fde2f3", "ground": "f9a8d4",
		"fog": "fde2f3", "fog_d": 0.01, "sun": 1.0, "sun_col": "fff0fa", "amb": 1.1, "accent": "fb7185",
		"props": ["lollipop", "lollipop", "cupcake", "donut", "candybox", "candybox"]},
}
const WORLD_THEMES := {
	"island": {
		"name": ["Insula Tropicală", "Tropical Island"], "desc": ["Ocean cu pești și rechini, plajă, animale pe insulă", "Ocean with fish and sharks, beach, island animals"],
		"floor_a": "e9d8a6", "floor_b": "e3cf94", "wall": "a16207", "sky_top": "1d78d6", "sky_hor": "bfe7ff", "ground": "3b82a0",
		"fog": "bfe7ff", "fog_d": 0.006, "sun": 1.2, "sun_col": "fff4d6", "amb": 1.0, "accent": "22d3ee",
		"props": ["tree", "tree", "rock", "tree"]},
	"wild": {
		"name": ["Pădurea Vânătorilor", "Hunters' Forest"], "desc": ["Pădure mare cu lac, căprioare, mistreți și iepuri", "Big forest with a lake, deer, boars and rabbits"],
		"floor_a": "3f7a2f", "floor_b": "4a8c37", "wall": "365314", "sky_top": "3b82f6", "sky_hor": "cfeadb", "ground": "2f5d27",
		"fog": "cfeadb", "fog_d": 0.01, "sun": 1.1, "sun_col": "fff4d6", "amb": 1.0, "accent": "facc15",
		"props": ["tree", "tree", "tree", "rock", "pine"]},
	"town": {
		"name": ["Orășelul", "Little Town"], "desc": ["Străzi, clădiri, magazin mare și un iaz", "Streets, buildings, a big shop and a pond"],
		"floor_a": "7d8a6a", "floor_b": "86946f", "wall": "334155", "sky_top": "3b82f6", "sky_hor": "dbeafe", "ground": "566a4a",
		"fog": "dbeafe", "fog_d": 0.008, "sun": 1.1, "sun_col": "fff4d6", "amb": 1.0, "accent": "f97316",
		"props": ["building", "building", "crate", "tree", "tree"]},
}
const ARENA_ORDER := ["city", "jungle", "space", "desert", "snow", "candy", "paintball"]
const BOT_NAMES := ["Nova", "PixelFox", "TurboTom", "Zigzag", "MegaMax", "LunaStar", "BlazeRunner", "Cosmo", "NinjaAlex",
	"DinoKing", "ByteBoy", "SkyWolf", "Pepper", "Rocky", "Comet", "Mavi", "Zuzu", "Tiger77", "Cipri", "RobiX", "Andra", "Bubble", "Thor9", "Mika"]

var cfg: Dictionary
var theme: Dictionary
var rng := RandomNumberGenerator.new()
var rects: Array = []
var fighters: Array = []
var player: Player
var astar: AStarGrid2D
var hud
var time_left := 300.0
var kill_limit := 15
var ended := false
var paused_ui := false
var quiz_open := false
var quiz_correct := 0
var quiz_time := 0.0
var quiz_streak := 0
var quiz_pool: Array = []
var orb: Area3D
var orb_t := 14.0
var orb_life := 0.0
var _fx_mats := {}
var survival := false
var paint := false
var prop_parent: Node
var build_mode := false
var shop_open := false

func _ready() -> void:
	theme = THEMES[cfg.arena]
	paint = cfg.arena == "paintball"
	rng.seed = hash(cfg.arena)
	kill_limit = cfg.get("kill_limit", 15)
	time_left = cfg.get("time", 300.0)
	_build_env()
	_build_floor()
	_build_props()
	_build_astar()
	var diff: String = cfg.get("difficulty", "normal")
	var skill: float = {"easy": 0.25, "normal": 0.5, "hard": 0.8}[diff]
	var dmg: float = {"easy": 0.5, "normal": 0.8, "hard": 1.1}[diff]
	player = Player.new()
	player.setup(self, Game.player_name, Game.look)
	add_child(player)
	fighters.append(player)
	player.global_position = random_spawn()
	player.equip(0)
	var names := BOT_NAMES.duplicate()
	names.shuffle()
	var lrng := RandomNumberGenerator.new()
	lrng.randomize()
	for i in int(cfg.get("players", 6)) - 1:
		var b := Bot.new()
		b.setup(self, names[i % names.size()], CharacterBuilder.random_look(lrng))
		b.skill = clampf(skill + lrng.randf_range(-0.15, 0.15), 0.05, 0.95)
		b.dmg_mult = dmg
		b.weapon_idx = lrng.randi() % Weapons.combat_count()
		add_child(b)
		b.global_position = random_spawn()
		fighters.append(b)
	quiz_pool = QuizData.QS.duplicate()
	quiz_pool.shuffle()
	var HudScript = load("res://scripts/hud.gd")
	hud = HudScript.new()
	hud.arena = self
	add_child(hud)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _exit_tree() -> void:
	get_tree().paused = false

# ---------- mediu ----------
var env_ref: Environment
var sky_mat: ProceduralSkyMaterial
var sun_light: DirectionalLight3D

func _build_env() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sm := ProceduralSkyMaterial.new()
	sm.sky_top_color = Color(theme.sky_top)
	sm.sky_horizon_color = Color(theme.sky_hor)
	sm.ground_bottom_color = Color(theme.ground)
	sm.ground_horizon_color = Color(theme.sky_hor)
	sky.sky_material = sm
	sky_mat = sm
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.ambient_light_energy = theme.amb * 0.5
	if survival:
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.9, 0.9, 0.92)
	elif cfg.get("arena", "") in ["city", "space"]:
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.55, 0.62, 0.9)
		env.ambient_light_energy = 1.1
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.tonemap_exposure = 0.6
	env.fog_enabled = true
	env.fog_light_color = Color(theme.fog)
	env.fog_density = theme.fog_d * 0.45
	if Game.is_realistic():
		env.ssao_enabled = true
		env.ssao_intensity = 2.5
		env.ssr_enabled = true
		env.volumetric_fog_enabled = true
		env.volumetric_fog_density = 0.012
		env.volumetric_fog_albedo = Color(theme.fog)
		env.adjustment_enabled = true
		env.adjustment_contrast = 1.08
		env.adjustment_saturation = 1.1
		env.tonemap_mode = Environment.TONE_MAPPER_ACES
	if Game.quality >= 2 or Game.is_realistic():
		env.glow_enabled = true
		env.glow_intensity = 0.6
		env.glow_bloom = 0.1
	env_ref = env
	var we := WorldEnvironment.new()
	we.environment = env
	add_child(we)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, 35, 0)
	sun.light_energy = theme.sun * 0.7
	sun.light_color = Color(theme.sun_col)
	sun.shadow_enabled = Game.quality >= 1
	if Game.is_realistic():
		sun.shadow_blur = 1.5
		sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	sun.directional_shadow_max_distance = 70.0
	sun_light = sun
	add_child(sun)
	Game.apply_quality(get_viewport())

func _build_floor() -> void:
	var img := Image.create(32, 32, true, Image.FORMAT_RGB8)
	var a := Color(theme.floor_a)
	var b := Color(theme.floor_b)
	for x in 32:
		for y in 32:
			img.set_pixel(x, y, a if ((x / 16) + (y / 16)) % 2 == 0 else b)
	img.generate_mipmaps()
	var tex := ImageTexture.create_from_image(img)
	var m := StandardMaterial3D.new()
	m.albedo_texture = tex
	m.uv1_scale = Vector3(HALF, HALF, 1)
	m.roughness = 0.9
	var mi := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(HALF * 2, HALF * 2)
	mi.mesh = pm
	mi.material_override = m
	add_child(mi)
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(HALF * 2 + 10, 2, HALF * 2 + 10)
	cs.shape = bs
	cs.position.y = -1.0
	body.add_child(cs)
	add_child(body)
	# ziduri
	for d in [Vector3(0, 0, -1), Vector3(0, 0, 1), Vector3(-1, 0, 0), Vector3(1, 0, 0)]:
		var wall := StaticBody3D.new()
		wall.collision_layer = Game.L_WORLD
		var wc := CollisionShape3D.new()
		var ws := BoxShape3D.new()
		var along := absf(d.x) < 0.5
		ws.size = Vector3(HALF * 2 + 2 if along else 1.0, 8.0, 1.0 if along else HALF * 2 + 2)
		wc.shape = ws
		wall.add_child(wc)
		wall.position = d * (HALF + 0.5) + Vector3(0, 4, 0)
		add_child(wall)
		var vis := CharacterBuilder.box(wall, ws.size, Color(theme.wall), Vector3.ZERO)
		vis.mesh.size = Vector3(ws.size.x, 3.0, ws.size.z) if true else ws.size
		vis.position.y = -2.5
		CharacterBuilder.box(wall, Vector3(ws.size.x * (1.0 if not along else 1.0), 0.15, ws.size.z), Color(theme.accent), Vector3(0, -1.0, 0), Vector3.ZERO, true)

# ---------- recuzite ----------
func _add_prop(visual: Node3D, center: Vector2, half: Vector2, height: float) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	body.position = Vector3(center.x, 0, center.y)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(half.x * 2, height, half.y * 2)
	cs.shape = bs
	cs.position.y = height / 2.0
	body.add_child(cs)
	body.add_child(visual)
	var par: Node = prop_parent if prop_parent != null else self
	par.add_child(body)
	if par == self:
		rects.append(Rect2(center - half, half * 2.0))
	return body

func _build_props() -> void:
	var kinds: Array = theme.props
	var step := 9.0
	var x := -HALF + 5.0
	while x < HALF - 3.0:
		var z := -HALF + 5.0
		while z < HALF - 3.0:
			var c := Vector2(x + rng.randf_range(-2, 2), z + rng.randf_range(-2, 2))
			if (absf(c.x) > 5.0 or absf(c.y) > 5.0) and rng.randf() < 0.8:
				var p := _make_prop(kinds[rng.randi() % kinds.size()])
				_add_prop(p.v, c, p.half, p.h)
			z += step
		x += step
	# cateva acoperiri joase aproape de centru
	for i in 6:
		var a := TAU * i / 6.0 + 0.3
		var c2 := Vector2(cos(a), sin(a)) * rng.randf_range(8, 13)
		var p2 := _make_prop("crate" if i % 2 == 0 else "wall")
		_add_prop(p2.v, c2, p2.half, p2.h)

func _make_prop(kind: String) -> Dictionary:
	var v := Node3D.new()
	var B := CharacterBuilder
	var half := Vector2(1, 1)
	var h := 2.0
	match kind:
		"building":
			var w := rng.randf_range(5, 8)
			var d := rng.randf_range(5, 8)
			h = rng.randf_range(6, 14)
			var cols := ["475569", "52525b", "3f3f46", "334155", "5b4b8a", "2b4a6f"]
			B.box(v, Vector3(w, h, d), Color(cols[rng.randi() % cols.size()]), Vector3(0, h / 2, 0))
			var neon := Color(theme.accent) if rng.randf() < 0.5 else Color("fde047")
			for yy in range(2, int(h) - 1, 3):
				B.box(v, Vector3(w + 0.06, 0.35, d + 0.06), neon, Vector3(0, yy, 0), Vector3.ZERO, true)
			B.box(v, Vector3(w + 0.3, 0.3, d + 0.3), Color("1f2937"), Vector3(0, h, 0))
			half = Vector2(w, d) / 2.0
		"crate":
			var s := rng.randf_range(1.8, 2.8)
			B.box(v, Vector3(s, s, s), Color("a16207") if theme.accent != "a855f7" else Color("64748b"), Vector3(0, s / 2, 0))
			B.box(v, Vector3(s + 0.05, 0.2, s + 0.05), Color("713f12"), Vector3(0, s * 0.15, 0))
			B.box(v, Vector3(s + 0.05, 0.2, s + 0.05), Color("713f12"), Vector3(0, s * 0.85, 0))
			half = Vector2(s, s) / 2.0
			h = s
		"wall":
			var long := rng.randf_range(5, 8)
			var along_x := rng.randf() < 0.5
			var sz := Vector3(long, 1.3, 1.0) if along_x else Vector3(1.0, 1.3, long)
			B.box(v, sz, Color(theme.wall).lightened(0.15), Vector3(0, 0.65, 0))
			B.box(v, sz + Vector3(0.1, 0.1, 0.1) * Vector3(1, 0, 1), Color(theme.accent), Vector3(0, 1.3, 0), Vector3.ZERO, true)
			(v.get_child(1) as MeshInstance3D).mesh.size.y = 0.1
			half = Vector2(sz.x, sz.z) / 2.0
			h = 1.4
		"tree":
			B.cyl(v, 0.45, 5.0, Color("6b4423"), Vector3(0, 2.5, 0))
			B.sphere(v, 2.6, Color("2f8a35"), Vector3(0, 5.8, 0))
			B.sphere(v, 1.9, Color("3da043"), Vector3(1.3, 4.9, 0.6))
			B.sphere(v, 1.7, Color("27782d"), Vector3(-1.2, 5.0, -0.7))
			half = Vector2(0.6, 0.6)
			h = 6.0
		"rock":
			var r := rng.randf_range(1.2, 2.0)
			var rc := Color(theme.wall).lightened(0.3) if theme.accent != "facc15" else Color("78716c")
			B.sphere(v, r, rc, Vector3(0, r * 0.6, 0), Vector3(1.2, 0.85, 1.0))
			half = Vector2(r, r) * 0.85
			h = r * 1.2
		"ruin":
			B.box(v, Vector3(3.5, 2.6, 3.5), Color("7c8a6a"), Vector3(0, 1.3, 0))
			B.box(v, Vector3(1.0, 5.0, 1.0), Color("6f7d5e"), Vector3(1.0, 2.5, 1.0))
			B.box(v, Vector3(3.6, 0.2, 3.6), Color("4d7c0f"), Vector3(0, 2.6, 0))
			half = Vector2(1.9, 1.9)
			h = 5.0
		"container":
			var cc: String = ["dc2626", "2563eb", "16a34a", "ea580c", "7c3aed"][rng.randi() % 5]
			var along := rng.randf() < 0.5
			var csz := Vector3(5.0, 2.6, 2.2) if along else Vector3(2.2, 2.6, 5.0)
			B.box(v, csz, Color(cc), Vector3(0, 1.3, 0))
			B.box(v, csz + Vector3(0.05, -2.4, 0.05), Color(cc).darkened(0.35), Vector3(0, 2.0, 0))
			half = Vector2(csz.x, csz.z) / 2.0
			h = 2.6
		"pillar":
			B.cyl(v, 1.0, 6.0, Color("334155"), Vector3(0, 3, 0))
			for yy in [1.5, 3.2, 4.9]:
				B.cyl(v, 1.08, 0.2, Color(theme.accent), Vector3(0, yy, 0)).material_override = B.mat(Color(theme.accent), true)
			half = Vector2(1, 1)
			h = 6.0
		"pyramid":
			var pm := CylinderMesh.new()
			pm.top_radius = 0.0
			pm.bottom_radius = 4.95
			pm.height = 5.0
			pm.radial_segments = 4
			B.part(v, pm, Color("d4a64a"), Vector3(0, 2.5, 0), Vector3(0, PI / 4, 0))
			half = Vector2(3.5, 3.5)
			h = 5.0
		"cactus":
			B.cyl(v, 0.4, 3.2, Color("2f9e44"), Vector3(0, 1.6, 0))
			B.cyl(v, 0.25, 1.0, Color("2f9e44"), Vector3(0.7, 1.9, 0), Vector3(0, 0, PI / 2))
			B.cyl(v, 0.25, 1.0, Color("2f9e44"), Vector3(0.95, 2.4, 0))
			B.cyl(v, 0.25, 0.9, Color("2f9e44"), Vector3(-0.65, 1.5, 0), Vector3(0, 0, PI / 2))
			B.cyl(v, 0.25, 0.9, Color("2f9e44"), Vector3(-0.9, 1.95, 0))
			half = Vector2(0.55, 0.55)
			h = 3.2
		"pine":
			B.cyl(v, 0.3, 1.5, Color("5b3a1e"), Vector3(0, 0.75, 0))
			B.cone(v, 1.9, 2.6, Color("1f6f43"), Vector3(0, 2.6, 0))
			B.cone(v, 1.5, 2.3, Color("25804d"), Vector3(0, 4.0, 0))
			B.cone(v, 1.0, 2.0, Color("2a9158"), Vector3(0, 5.3, 0))
			B.cone(v, 0.5, 0.6, Color("ffffff"), Vector3(0, 6.5, 0))
			half = Vector2(0.55, 0.55)
			h = 7.0
		"ice":
			var im := CharacterBuilder.box(v, Vector3(3.2, 2.6, 3.0), Color(0.55, 0.85, 1.0, 0.65), Vector3(0, 1.3, 0))
			var m := StandardMaterial3D.new()
			m.albedo_color = Color(0.55, 0.85, 1.0, 0.65)
			m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			m.roughness = 0.1
			im.material_override = m
			half = Vector2(1.6, 1.5)
			h = 2.6
		"snowman":
			B.sphere(v, 1.0, Color.WHITE, Vector3(0, 1.0, 0))
			B.sphere(v, 0.75, Color.WHITE, Vector3(0, 2.3, 0))
			B.sphere(v, 0.5, Color.WHITE, Vector3(0, 3.3, 0))
			B.cone(v, 0.09, 0.5, Color("f97316"), Vector3(0, 3.3, -0.5), Vector3(-PI / 2, 0, 0), 6)
			half = Vector2(1, 1)
			h = 3.8
		"lollipop":
			B.cyl(v, 0.2, 4.0, Color.WHITE, Vector3(0, 2, 0))
			var cols2 := ["ef4444", "f97316", "a855f7", "22c55e", "3b82f6"]
			B.cyl(v, 1.8, 0.5, Color(cols2[rng.randi() % 5]), Vector3(0, 4.6, 0), Vector3(PI / 2, 0, 0))
			B.cyl(v, 1.2, 0.55, Color.WHITE, Vector3(0, 4.6, 0), Vector3(PI / 2, 0, 0))
			B.cyl(v, 0.6, 0.6, Color(cols2[rng.randi() % 5]), Vector3(0, 4.6, 0), Vector3(PI / 2, 0, 0))
			half = Vector2(0.5, 0.5)
			h = 6.4
		"cupcake":
			B.cyl(v, 1.5, 1.8, Color("fbbf24"), Vector3(0, 0.9, 0))
			B.sphere(v, 1.8, Color("f472b6"), Vector3(0, 2.2, 0), Vector3(1, 0.8, 1))
			B.sphere(v, 0.35, Color("dc2626"), Vector3(0, 3.7, 0))
			half = Vector2(1.6, 1.6)
			h = 3.8
		"donut":
			var tm := TorusMesh.new()
			tm.inner_radius = 0.7
			tm.outer_radius = 1.8
			B.part(v, tm, Color("d97706"), Vector3(0, 0.55, 0))
			var tm2 := TorusMesh.new()
			tm2.inner_radius = 0.75
			tm2.outer_radius = 1.85
			B.part(v, tm2, Color("f472b6"), Vector3(0, 0.75, 0)).scale = Vector3(1, 0.6, 1)
			half = Vector2(1.8, 1.8)
			h = 1.2
		"candybox":
			var s2 := rng.randf_range(2.5, 4.0)
			var pal := ["f472b6", "60a5fa", "a3e635", "fbbf24", "c084fc"]
			B.box(v, Vector3(s2, s2, s2), Color(pal[rng.randi() % 5]), Vector3(0, s2 / 2, 0))
			B.box(v, Vector3(s2 + 0.05, 0.3, s2 + 0.05), Color.WHITE, Vector3(0, s2 * 0.5, 0))
			half = Vector2(s2, s2) / 2.0
			h = s2
	return {"v": v, "half": half, "h": h}

# ---------- cautare drum ----------
func _build_astar() -> void:
	astar = AStarGrid2D.new()
	astar.region = Rect2i(-int(HALF), -int(HALF), int(HALF) * 2, int(HALF) * 2)
	astar.cell_size = Vector2.ONE
	astar.offset = Vector2(0.5, 0.5)
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	astar.update()
	for r: Rect2 in rects:
		var g := r.grow(0.75)
		for cx in range(int(floor(g.position.x)), int(ceil(g.end.x))):
			for cy in range(int(floor(g.position.y)), int(ceil(g.end.y))):
				if astar.region.has_point(Vector2i(cx, cy)):
					astar.set_point_solid(Vector2i(cx, cy), true)

func _free_cell(c: Vector2i) -> Vector2i:
	c = Vector2i(clampi(c.x, -int(HALF), int(HALF) - 1), clampi(c.y, -int(HALF), int(HALF) - 1))
	if not astar.is_point_solid(c):
		return c
	for r in range(1, 6):
		for dx in range(-r, r + 1):
			for dy in range(-r, r + 1):
				var n := c + Vector2i(dx, dy)
				if astar.region.has_point(n) and not astar.is_point_solid(n):
					return n
	return c

func find_path(from: Vector3, to: Vector3) -> Array:
	var a := _free_cell(Vector2i(int(floor(from.x)), int(floor(from.z))))
	var b := _free_cell(Vector2i(int(floor(to.x)), int(floor(to.z))))
	var pts := astar.get_point_path(a, b)
	var out := []
	for p in pts:
		out.append(Vector3(p.x, 0, p.y))
	if out.is_empty():
		out.append(to)
	return out

func random_spawn() -> Vector3:
	var best := Vector3(0, 0.1, 0)
	var best_d := -1.0
	for i in 25:
		var p := Vector2(rng.randf_range(-HALF + 3, HALF - 3), rng.randf_range(-HALF + 3, HALF - 3))
		var ok := true
		for r: Rect2 in rects:
			if r.grow(1.6).has_point(p):
				ok = false
				break
		if not ok:
			continue
		var md := 999.0
		for f in fighters:
			if f.alive:
				md = minf(md, Vector2(f.global_position.x, f.global_position.z).distance_to(p))
		if md > best_d:
			best_d = md
			best = Vector3(p.x, 0.1, p.y)
		if md > 18.0:
			break
	return best

func respawn(f: Fighter) -> void:
	f.revive(random_spawn())
	if f is Player:
		hud.show_center("")

# ---------- lupta ----------
func _spread(dir: Vector3, spread: float) -> Vector3:
	if spread <= 0.0:
		return dir
	var up := Vector3.UP if absf(dir.y) < 0.98 else Vector3.RIGHT
	var b := Basis.looking_at(dir, up)
	var v := Vector3(randfn(0.0, spread), randfn(0.0, spread), -1.0)
	return (b * v).normalized()

func shoot(shooter: Fighter, w: Dictionary, origin: Vector3, dir: Vector3) -> void:
	var space := get_world_3d().direct_space_state
	var tcol := Weapons.tracer_color(w)
	var mz := shooter.muzzle_pos()
	Game.play_sfx(w.sfx, self, mz, 0.0 if shooter == player else -4.0)
	for i in int(w.pellets):
		var d := _spread(dir, w.spread)
		var q := PhysicsRayQueryParameters3D.create(origin, origin + d * w.range, Game.L_WORLD | Game.L_BODY, [shooter.get_rid()])
		var r := space.intersect_ray(q)
		var end: Vector3 = origin + d * w.range
		var hit = null
		if not r.is_empty():
			end = r.position
			hit = r.collider
		if w.kind != "melee":
			_tracer(mz, end, tcol, w.kind)
		if w.kind == "rocket":
			_explode(end - d * 0.3, w.splash, w.dmg, shooter)
		elif hit != null and hit.has_method("take_damage"):
			var head: bool = r.position.y > hit.global_position.y + 1.45
			hit.take_damage(w.dmg * shooter.dmg_mult * (1.5 if head else 1.0), shooter, head, w.kind == "frost")
			if hit is Car:
				_spark(r.position, r.normal, Color("fde047"))
			else:
				_blood(r.position, r.normal)
		elif hit != null:
			_spark(r.position, r.normal, tcol)
			on_world_hit(hit, shooter, w)

func stat(_k: String, _n := 1) -> void:
	pass

var streaks := {}

func is_water_at(_p: Vector3) -> bool:
	return false

func on_world_hit(_collider: Object, _shooter: Fighter, _w: Dictionary) -> void:
	pass

func _unshaded(c: Color) -> StandardMaterial3D:
	var key := c.to_html()
	if _fx_mats.has(key):
		return _fx_mats[key]
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	_fx_mats[key] = m
	return m

func _tracer(a: Vector3, b: Vector3, c: Color, kind: String) -> void:
	var l := a.distance_to(b)
	if l < 0.3:
		return
	var wd := 0.09 if kind == "rocket" else (0.035 if kind != "laser" else 0.06)
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(wd, wd, l)
	mi.mesh = bm
	mi.material_override = _unshaded(c)
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	mi.global_position = (a + b) / 2.0
	var d := (b - a).normalized()
	mi.look_at(b, Vector3.UP if absf(d.y) < 0.98 else Vector3.RIGHT)
	var tw := mi.create_tween()
	tw.tween_property(mi, "scale", Vector3(0.0, 0.0, 1.0), 0.14)
	tw.tween_callback(mi.queue_free)

func _burst(pos: Vector3, normal: Vector3, c: Color, amount: int, size: float, speed: float, life: float) -> void:
	var p := CPUParticles3D.new()
	p.one_shot = true
	p.emitting = true
	p.amount = amount
	p.lifetime = life
	p.explosiveness = 1.0
	var bm := BoxMesh.new()
	bm.size = Vector3(size, size, size)
	p.mesh = bm
	p.material_override = _unshaded(c)
	p.direction = normal if normal != Vector3.ZERO else Vector3.UP
	p.spread = 55.0
	p.initial_velocity_min = speed * 0.5
	p.initial_velocity_max = speed
	p.gravity = Vector3(0, -12, 0)
	add_child(p)
	p.global_position = pos
	get_tree().create_timer(life + 0.3).timeout.connect(p.queue_free)

func _blood(pos: Vector3, normal: Vector3) -> void:
	if paint:
		var cols := [Color("ec4899"), Color("22c55e"), Color("facc15"), Color("38bdf8"), Color("f97316"), Color("a855f7")]
		_burst(pos, normal, cols[randi() % cols.size()], 12, 0.1, 3.5, 0.8)
		return
	_burst(pos, normal, Color("d62839"), 7, 0.06, 3.5, 0.45)

func _spark(pos: Vector3, normal: Vector3, c: Color) -> void:
	_burst(pos, normal, c, 5, 0.05, 3.0, 0.3)

func _explode(pos: Vector3, radius: float, dmg: float, shooter: Fighter) -> void:
	Game.play_sfx("boom", self, pos, 2.0)
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	mi.mesh = sm
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = Color(1.0, 0.6, 0.15, 0.85)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mi.material_override = m
	add_child(mi)
	mi.global_position = pos
	mi.scale = Vector3.ONE * 0.5
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_property(mi, "scale", Vector3.ONE * radius * 0.9, 0.35)
	tw.tween_property(m, "albedo_color:a", 0.0, 0.35)
	tw.chain().tween_callback(mi.queue_free)
	_burst(pos, Vector3.UP, Color("57534e"), 14, 0.25, 6.0, 0.8)
	var targets := fighters.duplicate()
	targets.append_array(get_tree().get_nodes_in_group("creature"))
	for f in targets:
		if not f.alive:
			continue
		var d: float = (f.global_position + Vector3(0, 0.9, 0)).distance_to(pos)
		if d < radius:
			var k := clampf(1.0 - d / radius, 0.25, 1.0)
			var amount: float = dmg * k * shooter.dmg_mult * (0.5 if f == shooter else 1.0)
			f.take_damage(amount, shooter)
			_blood(f.global_position + Vector3(0, 1.0, 0), Vector3.UP)

func on_damage(victim, attacker, amount: float, head: bool) -> void:
	if attacker == player and victim != player:
		hud.hitmarker(head)
		Game.play_ui("hit")
		var l := Label3D.new()
		l.text = str(int(amount))
		l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		l.no_depth_test = true
		l.pixel_size = 0.008
		l.font_size = 64
		l.outline_size = 14
		l.modulate = Color("fde047") if head else Color.WHITE
		add_child(l)
		l.global_position = victim.global_position + Vector3(randf_range(-0.3, 0.3), 2.2, 0)
		var tw := l.create_tween().set_parallel(true)
		tw.tween_property(l, "position:y", l.position.y + 1.0, 0.7)
		tw.tween_property(l, "modulate:a", 0.0, 0.7)
		tw.chain().tween_callback(l.queue_free)
	if victim == player:
		hud.flash_damage()

func on_kill(victim, killer) -> void:
	var msg: String
	if killer == null or killer == victim:
		msg = ("%s a ieșit din joc" if Game.lang == "ro" else "%s is out") % victim.display_name
	else:
		msg = ("%s » %s" % [killer.display_name, victim.display_name])
	hud.feed(msg, killer == player or victim == player)
	streaks[victim] = 0
	if killer and killer != victim:
		streaks[killer] = streaks.get(killer, 0) + 1
		var sk: int = streaks[killer]
		if killer == player and sk >= 3 and not survival:
			hud.show_center((("Serie de %d eliminări!" if Game.lang == "ro" else "%d kill streak!") % sk), 2.5)
			Game.play_ui("good")
		elif killer != player and sk >= 5:
			hud.feed(("%s are o serie de %d!" if Game.lang == "ro" else "%s is on a %d streak!") % [killer.display_name, sk], false)
	if victim == player:
		hud.show_center("")
	if killer and killer.kills >= kill_limit and not ended:
		end_match()

func end_match() -> void:
	ended = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var list := fighters.duplicate()
	list.sort_custom(func(a, b): return a.kills > b.kills or (a.kills == b.kills and a.deaths < b.deaths))
	hud.show_results(list)

# ---------- intrebari-bonus ----------
func _spawn_orb() -> void:
	orb = Area3D.new()
	orb.collision_layer = 0
	orb.collision_mask = Game.L_BODY
	var cs := CollisionShape3D.new()
	var ss := SphereShape3D.new()
	ss.radius = 1.4
	cs.shape = ss
	cs.position.y = 1.2
	orb.add_child(cs)
	var core := CharacterBuilder.sphere(orb, 0.5, Color("22d3ee"), Vector3(0, 1.2, 0))
	core.material_override = CharacterBuilder.mat(Color("22d3ee"), true)
	var beam := CharacterBuilder.cyl(orb, 0.2, 30.0, Color(0.13, 0.83, 0.93, 0.3), Vector3(0, 15, 0))
	var bm := StandardMaterial3D.new()
	bm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bm.albedo_color = Color(0.13, 0.83, 0.93, 0.3)
	bm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	beam.material_override = bm
	beam.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var q := Label3D.new()
	q.text = "?"
	q.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	q.font_size = 96
	q.pixel_size = 0.01
	q.outline_size = 16
	q.position = Vector3(0, 2.4, 0)
	orb.add_child(q)
	add_child(orb)
	orb.global_position = random_spawn()
	orb.body_entered.connect(func(b):
		if b == player and not quiz_open:
			orb.queue_free()
			orb = null
			orb_t = 30.0
			open_quiz())
	orb_life = 70.0

func open_quiz() -> void:
	if quiz_pool.is_empty():
		quiz_pool = QuizData.QS.duplicate()
		quiz_pool.shuffle()
	var qd: Dictionary = quiz_pool.pop_back()
	var opts: Array = qd.o.duplicate()
	var correct = qd.o[0]
	opts.shuffle()
	quiz_correct = opts.find(correct)
	quiz_open = true
	quiz_time = 15.0
	Game.play_ui("pickup")
	hud.show_quiz(qd, opts)

func answer_quiz(i: int) -> void:
	if not quiz_open:
		return
	quiz_open = false
	var qd: Dictionary = hud.current_quiz
	var ok := i == quiz_correct
	if ok:
		player.hp = minf(player.max_hp, player.hp + 30.0)
		quiz_streak += 1
		Game.play_ui("good")
	else:
		quiz_streak = 0
		Game.play_ui("bad")
	hud.show_quiz_result(ok, hud.quiz_options[quiz_correct], qd.f)

func _unhandled_input(e: InputEvent) -> void:
	if quiz_open and e is InputEventKey and e.pressed and not e.echo:
		var n: int = e.physical_keycode - KEY_1
		if n >= 0 and n < 4:
			answer_quiz(n)
			get_viewport().set_input_as_handled()

func set_paused(p: bool) -> void:
	if ended:
		return
	paused_ui = p
	get_tree().paused = p
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if p else Input.MOUSE_MODE_CAPTURED

func _process(delta: float) -> void:
	if ended:
		return
	time_left -= delta
	if time_left <= 0.0:
		end_match()
		return
	if orb == null:
		orb_t -= delta
		if orb_t <= 0.0 and player.alive:
			_spawn_orb()
	else:
		orb_life -= delta
		orb.rotation.y += delta * 2.0
		if orb_life <= 0.0:
			orb.queue_free()
			orb = null
			orb_t = 20.0
	if quiz_open:
		quiz_time -= delta
		if quiz_time <= 0.0:
			answer_quiz(-1)
	for f in fighters:
		if f.alive and f.global_position.y < -8.0:
			f.take_damage(9999.0, null)
