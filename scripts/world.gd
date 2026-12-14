class_name World
extends Arena
# Lumea deschisa: supravietuire, inot, vanatoare, magazin, constructie.

const W_HALF := 70.0
const WATER_Y := -0.3
const SHOP_GROUPS := [
	["Mâncare și băuturi", "Food and drinks", [["bottle", 1, 5], ["bread", 1, 10], ["pizza", 1, 18], ["medkit", 1, 20]]],
	["Materiale de construcție", "Building materials", [["wood", 10, 10], ["stone", 10, 10], ["brick", 10, 16], ["glass", 10, 20], ["metal", 10, 30], ["concrete", 10, 18], ["asphalt", 10, 14]]],
	["Prieteni", "Pets", [["pet", 1, 80]]],
	["Echipament", "Gear", [["armor", 1, 60], ["boots", 1, 45], ["dmg1", 1, 120], ["dmg2", 1, 300]]],
]
const PET_GROUPS := [
	["Animale de casă", "House pets", [["pet_husky", 1, 80], ["pet_shiba", 1, 70], ["pet_horse", 1, 250], ["pet_cow", 1, 120], ["pet_alpaca", 1, 140], ["pet_donkey", 1, 110], ["pet_cat", 1, 60], ["pet_bunny", 1, 40], ["pet_pig", 1, 50], ["pet_fox", 1, 120], ["pet_panda", 1, 200], ["pet_monkey", 1, 150], ["pet_penguin", 1, 150]]],
	["Animale sălbatice (vin într-o cușcă)", "Wild animals (come in a cage)", [["pet_wolf", 1, 300], ["pet_lion", 1, 400], ["pet_tiger", 1, 400], ["pet_elephant", 1, 500], ["pet_giraffe", 1, 450]]],
	["Accesorii", "Accessories", [["cage", 1, 40], ["net", 1, 30]]],
]
const SELL_PRICES := {"meat": 8, "fish": 5, "shark_meat": 25, "wood": 1, "stone": 1, "brick": 1, "glass": 1, "metal": 3, "concrete": 1, "asphalt": 1, "space_rock": 20, "dino_meat": 18, "dragon_meat": 60, "pumpkin": 6, "tomato": 4, "corn": 4, "carrot": 3, "watermelon": 7, "lettuce": 3}
const BLOCKS := {
	"wood": Color("a8744a"), "stone": Color("8b95a1"), "brick": Color("b4543a"), "glass": Color("9bd5f0"),
	"metal": Color("a7b0ba"), "concrete": Color("c4c4c0"), "asphalt": Color("3f3f46"),
}
const LEGO_ORDER := ["lego_red", "lego_blue", "lego_yellow", "lego_green", "lego_white", "lego_black", "lego_orange"]
const LEGO_COLORS := {"lego_red": Color("e11d2a"), "lego_blue": Color("1d4ed8"), "lego_yellow": Color("facc15"), "lego_green": Color("16a34a"), "lego_white": Color("f5f5f4"), "lego_black": Color("27272a"), "lego_orange": Color("f97316")}
const BLOCK_ORDER := ["wood", "stone", "brick", "glass", "metal", "concrete", "asphalt"]
const ITEM_NAMES := {
	"lego_red": ["Lego roșu", "Red Lego"], "lego_blue": ["Lego albastru", "Blue Lego"], "lego_yellow": ["Lego galben", "Yellow Lego"], "lego_green": ["Lego verde", "Green Lego"],
	"lego_white": ["Lego alb", "White Lego"], "lego_black": ["Lego negru", "Black Lego"], "lego_orange": ["Lego portocaliu", "Orange Lego"],
	"meat": ["Carne", "Meat"], "fish": ["Pește", "Fish"], "shark_meat": ["Carne de rechin", "Shark meat"],
	"wood": ["Lemn", "Wood"], "stone": ["Piatră", "Stone"], "bottle": ["Sticlă cu apă", "Water bottle"],
	"bread": ["Pâine", "Bread"], "dino_meat": ["Carne de dinozaur", "Dino meat"], "pet": ["Animal de companie", "Pet"], "dmg1": ["Muniție întărită (+25% daune)", "Hardened ammo (+25% damage)"], "dmg2": ["Muniție de elită (+60% daune)", "Elite ammo (+60% damage)"], "medkit": ["Tratament medical", "Medical care"], "pizza": ["Pizza", "Pizza"],
	"brick": ["Cărămidă", "Brick"], "glass": ["Sticlă", "Glass"], "metal": ["Metal", "Metal"], "concrete": ["Beton", "Concrete"],
	"asphalt": ["Asfalt", "Asphalt"], "space_rock": ["Rocă spațială", "Space rock"], "armor": ["Armură (+50 viață)", "Armor (+50 health)"],
	"boots": ["Bocanci de alergat", "Running boots"],
	"pumpkin": ["Dovleac", "Pumpkin"], "tomato": ["Roșii", "Tomatoes"], "corn": ["Porumb", "Corn"], "carrot": ["Morcovi", "Carrots"], "watermelon": ["Pepene", "Watermelon"], "lettuce": ["Salată", "Lettuce"],
	"dragon_meat": ["Carne de dragon", "Dragon meat"], "cage": ["Cușcă pentru animale", "Animal cage"], "net": ["Plasă de capturat animale", "Capture net"],
	"pet_dog": ["Câine", "Dog"], "pet_husky": ["Husky", "Husky"], "pet_shiba": ["Shiba Inu", "Shiba Inu"], "pet_horse": ["Cal", "Horse"], "pet_cow": ["Vacă", "Cow"], "pet_alpaca": ["Alpaca", "Alpaca"], "pet_donkey": ["Măgar", "Donkey"], "pet_wolf": ["Lup (sălbatic, în cușcă)", "Wolf (wild, caged)"], "pet_cat": ["Pisică", "Cat"], "pet_bunny": ["Iepuraș", "Bunny"], "pet_pig": ["Purcel", "Piglet"], "pet_fox": ["Vulpe", "Fox"], "pet_panda": ["Panda", "Panda"], "pet_monkey": ["Maimuță", "Monkey"], "pet_penguin": ["Pinguin", "Penguin"],
	"pet_lion": ["Leu (sălbatic, în cușcă)", "Lion (wild, caged)"], "pet_tiger": ["Tigru (sălbatic, în cușcă)", "Tiger (wild, caged)"], "pet_elephant": ["Elefant (în cușcă)", "Elephant (caged)"], "pet_giraffe": ["Girafă (în cușcă)", "Giraffe (caged)"],
}

var world_id := "island"
var land_rects: Array = []
var shop_pos := Vector3.ZERO
var stores: Array = []
var shop_mode := ""
var gym_reps := 0
var _gym_t := 0.0
var hunger := 100.0
var thirst := 100.0
var oxygen := 25.0
var coins := 20
var creative := false
var inv := {"lego_red": 999999, "lego_blue": 999999, "lego_yellow": 999999, "lego_green": 999999, "lego_white": 999999, "lego_black": 999999, "lego_orange": 999999, "meat": 0, "fish": 0, "shark_meat": 0, "wood": 0, "stone": 0, "bottle": 1, "bread": 0, "pizza": 0, "brick": 0, "glass": 0, "metal": 0, "concrete": 0, "asphalt": 0, "space_rock": 0, "dino_meat": 0, "dragon_meat": 0, "cage": 0, "net": 0, "pumpkin": 0, "tomato": 0, "corn": 0, "carrot": 0, "watermelon": 0, "lettuce": 0}
var owned := {}
var pickups: Array = []
var blocks := {}
var block_type := "wood"
var sv_label: Label
var inv_label: Label
var tip_label: Label
var mode_label: Label
var water_overlay: ColorRect
var shop_panel: PanelContainer
var shop_box: VBoxContainer
const MISSIONS := [
	{"id": "dragon", "name": ["Vânătorul de dragoni", "Dragon hunter"], "desc": ["Învinge 3 dragoni din Pădurea Dragonilor (oraș/sălbăticie, la nord de start; au poartă magică)", "Defeat 3 dragons in the Dragon Forest (north of the start, magic gate)"], "stat": "kill_dragon", "qty": 3, "reward": 300, "world": "town"},
	{"id": "gym", "name": ["Sportivul", "The athlete"], "desc": ["Fă 20 de repetări la sala de sport (T înăuntru)", "Do 20 gym reps (T inside)"], "stat": "gym", "qty": 20, "reward": 60, "world": "town"},
	{"id": "boar", "name": ["Prima vânătoare", "First hunt"], "desc": ["Vânează 1 mistreț", "Hunt 1 boar"], "stat": "kill_boar", "qty": 1, "reward": 15},
	{"id": "fish", "name": ["Pescarul", "The fisher"], "desc": ["Prinde 3 pești", "Catch 3 fish"], "stat": "kill_fish", "qty": 3, "reward": 15},
	{"id": "wood", "name": ["Tăietorul", "The woodcutter"], "desc": ["Adună 10 lemne", "Collect 10 wood"], "stat": "wood", "qty": 10, "reward": 12},
	{"id": "build", "name": ["Constructorul", "The builder"], "desc": ["Pune 8 blocuri", "Place 8 blocks"], "stat": "blocks", "qty": 8, "reward": 20},
	{"id": "swim", "name": ["Înotătorul", "The swimmer"], "desc": ["Înoată 150 m", "Swim 150 m"], "stat": "swim", "qty": 150, "reward": 20},
	{"id": "quiz", "name": ["Elevul isteț", "The smart student"], "desc": ["Răspunde corect la 3 întrebări-bonus", "Answer 3 bonus questions correctly"], "stat": "quiz", "qty": 3, "reward": 25},
	{"id": "sell", "name": ["Negustorul", "The trader"], "desc": ["Vinde mărfuri de 40 de monede", "Sell goods worth 40 coins"], "stat": "sold", "qty": 40, "reward": 20},
	{"id": "steal", "name": ["Hoțul de mașini", "Car thief"], "desc": ["Fură o mașină din trafic", "Steal a car from traffic"], "stat": "steal", "qty": 1, "reward": 30, "world": "town"},
	{"id": "roof", "name": ["Privește orașul", "City view"], "desc": ["Urcă pe acoperișul unui bloc", "Climb to a rooftop"], "stat": "roof", "qty": 1, "reward": 35, "world": "town"},
	{"id": "deliver", "name": ["Curierul", "The courier"], "desc": ["Ajunge la 3 baloane de livrare (cu orice vehicul)", "Reach 3 delivery beacons (any vehicle)"], "stat": "deliver", "qty": 3, "reward": 40},
	{"id": "drive", "name": ["Șoferul", "The driver"], "desc": ["Condu 2000 m cu o mașină", "Drive 2000 m in a car"], "stat": "drive", "qty": 2000, "reward": 30},
	{"id": "ride2", "name": ["Motociclistul", "The rider"], "desc": ["Mergi 1500 m cu motocicleta, bicicleta sau trotineta", "Ride 1500 m on a motorbike, bicycle or scooter"], "stat": "ride2", "qty": 1500, "reward": 35},
	{"id": "sail", "name": ["Căpitanul", "The captain"], "desc": ["Navighează 400 m cu barca sau caiacul", "Sail 400 m in a boat or kayak"], "stat": "sail", "qty": 400, "reward": 35},
	{"id": "fly", "name": ["Pilotul", "The pilot"], "desc": ["Zboară 120 de secunde cu un avion sau elicopter", "Fly 120 seconds in a plane or helicopter"], "stat": "fly", "qty": 120, "reward": 60},
	{"id": "space", "name": ["Astronautul", "The astronaut"], "desc": ["Petrece 60 de secunde în spațiu (peste 600 m)", "Spend 60 seconds in space (above 600 m)"], "stat": "space", "qty": 60, "reward": 120},
	{"id": "meteor", "name": ["Vânătorul de meteoriți", "Meteor hunter"], "desc": ["Sparge 5 meteoriți cu racheta spațială (click)", "Break 5 meteors with the space rocket (click)"], "stat": "meteor", "qty": 5, "reward": 100},
	{"id": "dino", "name": ["Invazia dinozaurilor", "Dinosaur invasion"], "desc": ["Elimină 8 dinozauri și vinde carnea lor", "Defeat 8 dinosaurs and sell their meat"], "stat": "dino", "qty": 8, "reward": 150},
	{"id": "tornado", "name": ["Scapă de tornadă", "Escape the tornado"], "desc": ["Supraviețuiește 45 de secunde cu o tornadă pe urmele tale", "Survive 45 seconds with a tornado chasing you"], "stat": "tornado", "qty": 45, "reward": 120},
	{"id": "jetpack", "name": ["Omul de fier", "Iron man"], "desc": ["Zboară 60 de secunde cu jetpack-ul din garaj (N)", "Fly 60 seconds with the jetpack from the garage (N)"], "stat": "jetfly", "qty": 60, "reward": 100},
	{"id": "race", "name": ["Cursa orașului", "City race"], "desc": ["Treci prin 8 puncte de control cu orice vehicul (stâlpi verzi)", "Drive through 8 checkpoints with any vehicle (green pillars)"], "stat": "checkpoint", "qty": 8, "reward": 130},
	{"id": "heli", "name": ["Pilot de elicopter", "Helicopter pilot"], "desc": ["Zboară 60 de secunde cu elicopterul (Y lângă el)", "Fly the helicopter for 60 seconds"], "stat": "heli_t", "qty": 60, "reward": 70},
	{"id": "jetace", "name": ["Pilot de vânătoare", "Fighter ace"], "desc": ["Zboară 90 de secunde cu avionul de luptă", "Fly the fighter jet for 90 seconds"], "stat": "jet_t", "qty": 90, "reward": 110},
	{"id": "tankdrive", "name": ["Tanchistul", "Tank driver"], "desc": ["Condu tancul 500 m", "Drive the tank 500 m"], "stat": "tank_m", "qty": 500, "reward": 80},
	{"id": "service", "name": ["Serviciul orașului", "City service"], "desc": ["Condu 1000 m cu taxi, poliție, ambulanță, pompieri, gunoi sau dubă", "Drive 1000 m in a taxi, police, ambulance, fire truck, garbage or delivery van"], "stat": "service_m", "qty": 1000, "reward": 90},
	{"id": "racecar", "name": ["Pilot de curse", "Race driver"], "desc": ["Condu 2000 m cu mașina de curse", "Drive 2000 m in the race car"], "stat": "racecar_m", "qty": 2000, "reward": 100},
	{"id": "school", "name": ["Elevul la școală", "Student at school"], "desc": ["În școală (în oraș, în stânga) apasă T la tablă și răspunde corect la 8 întrebări", "In the school (in town, to the left) press T at the board and answer 8 questions correctly"], "stat": "lesson", "qty": 8, "reward": 80, "world": "town"},
	{"id": "chute", "name": ["Parașutistul", "The skydiver"], "desc": ["Aterizează o dată cu parașuta", "Land once with a parachute"], "stat": "chute", "qty": 1, "reward": 40},
	{"id": "wreck", "name": ["Demolatorul", "The demolisher"], "desc": ["Distruge 2 vehicule", "Destroy 2 vehicles"], "stat": "wreck", "qty": 2, "reward": 50},
	{"id": "sleep", "name": ["Somn bun", "Good sleep"], "desc": ["Dormi o noapte într-un pat", "Sleep a night in a bed"], "stat": "sleep", "qty": 1, "reward": 15},
	{"id": "kart", "name": ["Campionul de karting", "Karting champion"], "desc": ["Fă 3 ture pe Circuitul de karting (vest de oraș) cu orice vehicul. Dacă termini primul primești +100 bonus!", "Do 3 laps on the Kart circuit (west of town) in any vehicle. Finish first for a +100 bonus!"], "stat": "kart_lap", "qty": 3, "reward": 90},
	{"id": "energy", "name": ["Inginerul de energie", "Energy engineer"], "desc": ["Vizitează cele 5 panouri ℹ din Parcul de energie verde (sud-est) și află cum se face curentul", "Visit the 5 ℹ boards in the Green Energy Park (south-east) and learn how electricity is made"], "stat": "energy_info", "qty": 5, "reward": 80},
	{"id": "range", "name": ["Trăgătorul de elită", "Sharpshooter"], "desc": ["Nimerește 20 de ținte în poligonul Bazei militare (nord-vest)", "Hit 20 targets at the Military base range (north-west)"], "stat": "target", "qty": 20, "reward": 70},
	{"id": "zombie", "name": ["Noaptea zombilor", "Zombie night"], "desc": ["Zombi de desen animat apar în jurul tău. Elimină 10!", "Cartoon zombies appear around you. Defeat 10!"], "stat": "kill_zombie", "qty": 10, "reward": 110},
	{"id": "summit", "name": ["Alpinistul", "The climber"], "desc": ["Urcă pe vârful Muntelui înzăpezit (nord-est de oraș, ~300 m), pe jos sau cu jetpack-ul", "Climb to the top of the Snowy Mountain (north-east of town), on foot or with the jetpack"], "stat": "summit", "qty": 1, "reward": 70},
	{"id": "farm", "name": ["Fermierul", "The farmer"], "desc": ["Culege 12 legume de la Fermă (la sud de oraș) lovindu-le; fiecare te învață ceva. Apoi vinde-le la magazin!", "Harvest 12 crops at the Farm (south of town) by hitting them; each teaches something. Then sell them at the shop!"], "stat": "harvest", "qty": 12, "reward": 80},
	{"id": "sled", "name": ["Săniuța", "The sledder"], "desc": ["Mergi 600 m cu sania sau skateboardul (Muntele înzăpezit, nord-est)", "Ride 600 m on the sled or skateboard (Snowy Mountain, north-east)"], "stat": "sled_m", "qty": 600, "reward": 70},
	{"id": "arch", "name": ["Arhitectul", "The architect"], "desc": ["Construiește 25 de blocuri", "Place 25 blocks"], "stat": "blocks", "qty": 25, "reward": 50},
	{"id": "shark", "name": ["Curajosul", "The brave"], "desc": ["Învinge un rechin", "Defeat a shark"], "stat": "kill_shark", "qty": 1, "reward": 60, "world": "island"},
	{"id": "deer", "name": ["Vânătorul de căprioare", "Deer hunter"], "desc": ["Vânează 2 căprioare", "Hunt 2 deer"], "stat": "kill_deer", "qty": 2, "reward": 30, "world": "wild"},
]
var stats := {}
var cars: Array = []
var service_pos := Vector3.ZERO
var mt_pos := Vector3(40, 0, -40)
const AIRPORT := Vector2i(2, 0)
var airport_spawned := false
var kart_spawned := false
var sled_spawned := false
var energy_seen := {}
var zombies: Array = []
var _zomb_t := 0.0
var spawned: Array = []
var loc_label: Label
var base_fog := 0.0
const GRID := 1200.0
const COUNTRIES_RO := [
	["Canada", "Groenlanda", "Islanda", "Norvegia", "Finlanda", "Rusia", "Rusia"],
	["SUA", "Irlanda", "Franța", "Germania", "Polonia", "Ucraina", "Kazahstan"],
	["Mexic", "Spania", "Italia", "România", "Turcia", "Iran", "China"],
	["Brazilia", "Maroc", "Algeria", "Egipt", "Arabia Saudită", "India", "Japonia"],
	["Argentina", "Nigeria", "Congo", "Kenya", "Madagascar", "Indonezia", "Australia"],
]
const COUNTRIES_EN := [
	["Canada", "Greenland", "Iceland", "Norway", "Finland", "Russia", "Russia"],
	["USA", "Ireland", "France", "Germany", "Poland", "Ukraine", "Kazakhstan"],
	["Mexico", "Spain", "Italy", "Romania", "Turkey", "Iran", "China"],
	["Brazil", "Morocco", "Algeria", "Egypt", "Saudi Arabia", "India", "Japan"],
	["Argentina", "Nigeria", "Congo", "Kenya", "Madagascar", "Indonesia", "Australia"],
]

func country_at(p: Vector3) -> String:
	var cx := int(floor((p.x + GRID / 2.0) / GRID)) + 3
	var cz := int(floor((p.z + GRID / 2.0) / GRID)) + 2
	if cx < 0 or cx > 6 or cz < 0 or cz > 4:
		return tx("Ocean", "Ocean")
	return (COUNTRIES_RO if Game.lang == "ro" else COUNTRIES_EN)[cz][cx]

func on_mountain(p: Vector3) -> bool:
	return world_id == "wild" and Vector2(p.x - mt_pos.x, p.z - mt_pos.z).length() < 34.0 and p.y > 10.0

func _repair_cost(c: Car) -> int:
	return maxi(5, int(ceil((c.max_hp - c.hp) / 4.0)))

func repair_car() -> void:
	var c: Car = player.car
	if c == null or c.hp >= c.max_hp:
		say(tx("Vehiculul e deja în regulă.", "The vehicle is already fine."))
		return
	var cost := _repair_cost(c)
	if coins < cost:
		say(tx("Nu ai destule monede (%d).", "Not enough coins (%d).") % cost)
		return
	coins -= cost
	c.repair()
	Game.play_ui("good")
	say(tx("Vehicul reparat! -%d monede", "Vehicle repaired! -%d coins") % cost)

func _icon(c: Color) -> ColorRect:
	var r := ColorRect.new()
	r.color = c
	r.custom_minimum_size = Vector2(16, 16)
	return r

func _bar_row(parent: Control, key: String, col: Color) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.add_child(_icon(col))
	var nm := _lbl(17, Color("e2e8f0"))
	nm.custom_minimum_size = Vector2(62, 0)
	row.add_child(nm)
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(120, 14)
	bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bar.show_percentage = false
	var fill := StyleBoxFlat.new()
	fill.bg_color = col
	fill.set_corner_radius_all(4)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0, 0, 0, 0.45)
	bg.set_corner_radius_all(4)
	bar.add_theme_stylebox_override("fill", fill)
	bar.add_theme_stylebox_override("background", bg)
	row.add_child(bar)
	var val := _lbl(17, Color.WHITE)
	val.custom_minimum_size = Vector2(36, 0)
	val.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	row.add_child(val)
	parent.add_child(row)
	hud_w[key] = {"row": row, "name": nm, "bar": bar, "val": val}

func _build_panel(root: Control) -> void:
	var pan := PanelContainer.new()
	pan.position = Vector2(12, 56)
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.03, 0.06, 0.12, 0.45)
	sb.set_corner_radius_all(10)
	sb.set_content_margin_all(7)
	pan.add_theme_stylebox_override("panel", sb)
	pan.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 5)
	pan.add_child(vb)
	_bar_row(vb, "hunger", Color("f59e0b"))
	_bar_row(vb, "thirst", Color("38bdf8"))
	_bar_row(vb, "air", Color("a5f3fc"))
	var crow := HBoxContainer.new()
	crow.add_theme_constant_override("separation", 8)
	var ci := _icon(Color("facc15"))
	crow.add_child(ci)
	var cl := _lbl(18, Color("fde047"))
	crow.add_child(cl)
	vb.add_child(crow)
	hud_w["coins"] = cl
	vb.add_child(HSeparator.new())
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 14)
	grid.add_theme_constant_override("v_separation", 3)
	var items := [["meat", Color("ef4444")], ["fish", Color("60a5fa")], ["shark_meat", Color("f43f5e")], ["bread", Color("d9a066")],
		["wood", Color("92400e")], ["stone", Color("9ca3af")], ["bottle", Color("7dd3fc")],
		["pizza", Color("f59e0b")], ["brick", Color("b45309")], ["glass", Color("a5f3fc")], ["metal", Color("94a3b8")],
		["concrete", Color("6b7280")], ["asphalt", Color("374151")], ["space_rock", Color("c084fc")], ["dino_meat", Color("84cc16")], ["dragon_meat", Color("a855f7")], ["pumpkin", Color("f97316")], ["tomato", Color("dc2626")], ["corn", Color("facc15")], ["carrot", Color("fb923c")], ["watermelon", Color("22c55e")], ["lettuce", Color("86efac")]]
	for it in items:
		var cell := HBoxContainer.new()
		cell.add_theme_constant_override("separation", 6)
		cell.add_child(_icon(it[1]))
		var l := _lbl(14, Color("e2e8f0"))
		l.custom_minimum_size = Vector2(80, 0)
		cell.add_child(l)
		grid.add_child(cell)
		hud_w["inv_" + it[0]] = l
	vb.add_child(grid)
	var mrow := VBoxContainer.new()
	var ml := _lbl(16, Color("fde68a"))
	ml.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	ml.custom_minimum_size = Vector2(240, 0)
	mrow.add_child(ml)
	var mb := ProgressBar.new()
	mb.custom_minimum_size = Vector2(240, 8)
	mb.show_percentage = false
	mrow.add_child(mb)
	vb.add_child(HSeparator.new())
	vb.add_child(mrow)
	hud_w["mission"] = ml
	hud_w["mission_bar"] = mb
	hud_w["mission_box"] = mrow
	root.add_child(pan)
	# timp / locatie in dreapta sus
	time_label = _lbl(18, Color("c7d2fe"))
	time_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	time_label.position = Vector2(-640, 40)
	time_label.custom_minimum_size = Vector2(620, 0)
	time_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	root.add_child(time_label)
	sleep_fade = ColorRect.new()
	sleep_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	sleep_fade.color = Color(0, 0, 0, 1)
	sleep_fade.modulate.a = 0.0
	sleep_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(sleep_fade)

func _update_panel() -> void:
	var h := hud_w
	h.hunger.name.text = tx("Foame", "Hunger")
	h.hunger.bar.value = hunger
	h.hunger.val.text = str(int(hunger))
	h.thirst.name.text = tx("Sete", "Thirst")
	h.thirst.bar.value = thirst
	h.thirst.val.text = str(int(thirst))
	h.air.row.visible = oxygen < 24.0 or player.in_water
	h.air.name.text = tx("Aer", "Air")
	h.air.bar.max_value = 25.0
	h.air.bar.value = oxygen
	h.air.val.text = str(int(oxygen))
	h.coins.text = "%d %s" % [coins, tx("monede", "coins")]
	for k in ["meat", "fish", "shark_meat", "bread", "wood", "stone", "bottle", "pizza", "brick", "glass", "metal", "concrete", "asphalt", "space_rock", "dino_meat", "dragon_meat", "pumpkin", "tomato", "corn", "carrot", "watermelon", "lettuce"]:
		h["inv_" + k].text = "%s %d" % [item_name(k), inv[k]]
		h["inv_" + k].get_parent().visible = inv[k] > 0 or k == "bottle"
	var mm := get_mission(active_mission)
	h.mission_box.visible = not mm.is_empty()
	if not mm.is_empty():
		h.mission.text = "★ " + Game.pick(mm.name) + "\n" + Game.pick(mm.desc) + " (%d/%d)" % [int(mission_progress()), mm.qty]
		h.mission_bar.max_value = mm.qty
		h.mission_bar.value = mission_progress()

func _fmt_time(sec: float) -> String:
	return "%d:%02d" % [int(sec) / 60, int(sec) % 60]

func _update_time_label() -> void:
	var elev := sin(day_t * TAU)
	if elev < 0.0:
		time_label.text = tx("Noapte · dimineața peste ", "Night · morning in ") + _fmt_time((1.0 - day_t) * DAY_LEN)
	else:
		time_label.text = tx("Zi · seara peste ", "Day · evening in ") + _fmt_time((0.5 - day_t) * DAY_LEN)

func _nearest_bed() -> Node3D:
	beds = beds.filter(func(b): return is_instance_valid(b))
	for b in beds:
		if b.global_position.distance_to(player.global_position) < 3.2:
			return b
	return null

func sleep_now() -> void:
	if sin(day_t * TAU) >= 0.0:
		say(tx("Nu ți-e somn, e zi. Poți dormi doar noaptea.", "Not sleepy, it's daytime. You can only sleep at night."))
		return
	var tw := create_tween()
	tw.tween_property(sleep_fade, "modulate:a", 1.0, 0.8)
	tw.tween_callback(func():
		day_t = 0.01
		stat("sleep")
		player.hp = player.max_hp
		hunger = maxf(10.0, hunger - 15.0)
		thirst = maxf(10.0, thirst - 15.0)
		say(tx("Bună dimineața! Te-ai odihnit.", "Good morning! You feel rested.")))
	tw.tween_property(sleep_fade, "modulate:a", 0.0, 1.4)

func _build_airport_sign() -> void:
	var l := Label3D.new()
	l.text = tx("AEROPORT ➜ 280 m est\nKARTING ➜ 280 m vest\nBAZA MILITARĂ ➜ nord-vest\nENERGIE VERDE ➜ sud-est\nFERMA ➜ sud\nMUNTELE ÎNZĂPEZIT ➜ nord-est", "AIRPORT ➜ 280 m east\nKARTING ➜ 280 m west\nMILITARY BASE ➜ north-west\nGREEN ENERGY ➜ south-east\nFARM ➜ south\nSNOWY MOUNTAIN ➜ north-east")
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.pixel_size = 0.014
	l.font_size = 70
	l.outline_size = 16
	l.modulate = Color("fde047")
	l.position = shop_pos + Vector3(0, 9.0, 0)
	add_child(l)

const SKY := ["building-a", "building-b", "building-c", "building-d", "building-e", "building-f", "building-g", "building-h",
	"building-skyscraper-a", "building-skyscraper-b", "building-skyscraper-c", "building-skyscraper-d", "building-skyscraper-e"]

func _aabb_of(n: Node3D) -> AABB:
	var res := AABB()
	var first := true
	var stack: Array = [n]
	while not stack.is_empty():
		var c = stack.pop_back()
		if c is MeshInstance3D:
			var bb: AABB = c.transform * c.get_aabb()
			if first:
				res = bb
				first = false
			else:
				res = res.merge(bb)
		for ch in c.get_children():
			stack.append(ch)
	return res

func _kenney_building(parent: Node3D, pos: Vector3, rr: RandomNumberGenerator) -> void:
	var name: String = SKY[rr.randi() % SKY.size()]
	var path := "res://assets/kenney/city/%s.glb" % name
	if not ResourceLoader.exists(path):
		return
	var inst: Node3D = load(path).instantiate()
	var sk := name.contains("skyscraper")
	var scl := rr.randf_range(11.0, 14.0) if sk else rr.randf_range(9.0, 12.0)
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	inst.scale = Vector3.ONE * scl
	var bb := _aabb_of(inst)
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(bb.size.x * scl * 0.95, bb.size.y * scl, bb.size.z * scl * 0.95)
	cs.shape = bs
	cs.position = Vector3(0, bb.size.y * scl / 2.0, 0)
	body.add_child(cs)
	body.add_child(inst)
	parent.add_child(body)
	body.global_position = pos
	body.rotation.y = float(rr.randi() % 4) * PI / 2.0

func _build_service() -> void:
	service_pos = shop_pos + Vector3(13, 0, 0)
	var v := Node3D.new()
	var B := CharacterBuilder
	B.box(v, Vector3(9.0, 0.3, 7.0), Color("1d4ed8"), Vector3(0, 3.6, 0))
	for sx in [-4.2, 4.2]:
		for sz in [-3.2, 3.2]:
			B.box(v, Vector3(0.3, 3.6, 0.3), Color("e5e7eb"), Vector3(sx, 1.8, sz))
	B.box(v, Vector3(8.0, 0.04, 6.0), Color("475569"), Vector3(0, 0.04, 0))
	B.box(v, Vector3(2.0, 0.05, 6.0), Color("facc15"), Vector3(0, 0.07, 0))
	var l := Label3D.new()
	l.text = tx("SERVICE AUTO", "AUTO SERVICE")
	l.font_size = 100
	l.pixel_size = 0.012
	l.outline_size = 16
	l.position = Vector3(0, 5.0, 3.4)
	v.add_child(l)
	var l2 := Label3D.new()
	l2.text = tx("T: repară vehiculul", "T: repair vehicle")
	l2.font_size = 50
	l2.pixel_size = 0.01
	l2.outline_size = 10
	l2.position = Vector3(0, 4.1, 3.4)
	v.add_child(l2)
	add_child(v)
	v.global_position = service_pos

func _build_mountain() -> void:
	var cm := CylinderMesh.new()
	cm.top_radius = 4.0
	cm.bottom_radius = 34.0
	cm.height = 18.0
	cm.radial_segments = 12
	cm.rings = 1
	var mi := MeshInstance3D.new()
	mi.mesh = cm
	mi.material_override = CharacterBuilder.mat(Color("6b8f4e"))
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	var cs := CollisionShape3D.new()
	cs.shape = cm.create_convex_shape()
	body.add_child(cs)
	body.add_child(mi)
	add_child(body)
	body.global_position = mt_pos + Vector3(0, 9.0, 0)
	var snow := CharacterBuilder.cyl(body, 4.3, 0.6, Color("f8fafc"), Vector3(0, 8.8, 0))
	snow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var lb := Label3D.new()
	lb.text = tx("PARAPANTĂ", "PARAGLIDER")
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.pixel_size = 0.02
	lb.font_size = 60
	lb.outline_size = 14
	lb.position = Vector3(0, 13.0, 0)
	body.add_child(lb)

func _gen_airport(node: Node3D) -> void:
	prop_parent = node
	var org := Vector2(AIRPORT.x * 140.0, AIRPORT.y * 140.0)
	var B := CharacterBuilder
	_slab(Rect2(org - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color("9ca3af"), false)
	B.box(node, Vector3(44.0, 0.05, 130.0), Color("3f3f46"), Vector3(org.x, 0.04, org.y))
	for i in 12:
		B.box(node, Vector3(0.6, 0.06, 5.0), Color("f8fafc"), Vector3(org.x, 0.07, org.y - 58.0 + i * 10.5))
	for sx in [-20.0, 20.0]:
		B.box(node, Vector3(0.5, 0.06, 130.0), Color("f8fafc"), Vector3(org.x + sx, 0.07, org.y))
	# terminal, turn, hangar
	B.box(node, Vector3(30.0, 9.0, 12.0), Color("e2e8f0"), Vector3(org.x + 55.0, 4.5, org.y - 20.0))
	B.box(node, Vector3(30.2, 2.6, 12.2), Color("38bdf8"), Vector3(org.x + 55.0, 6.0, org.y - 20.0))
	B.cyl(node, 2.0, 22.0, Color("cbd5e1"), Vector3(org.x + 55.0, 11.0, org.y + 12.0))
	B.cyl(node, 3.6, 3.0, Color("38bdf8"), Vector3(org.x + 55.0, 23.0, org.y + 12.0))
	B.box(node, Vector3(26.0, 10.0, 18.0), Color("94a3b8"), Vector3(org.x - 52.0, 5.0, org.y + 30.0))
	var l := Label3D.new()
	l.text = tx("AEROPORT", "AIRPORT")
	l.font_size = 140
	l.pixel_size = 0.03
	l.outline_size = 20
	l.position = Vector3(org.x + 55.0, 14.0, org.y - 13.5)
	node.add_child(l)
	# colizii pentru cladiri
	for r in [[Vector3(org.x + 55.0, 4.5, org.y - 20.0), Vector3(30, 9, 12)], [Vector3(org.x + 55.0, 11.0, org.y + 12.0), Vector3(4, 22, 4)], [Vector3(org.x - 52.0, 5.0, org.y + 30.0), Vector3(26, 10, 18)]]:
		var sb := StaticBody3D.new()
		sb.collision_layer = Game.L_WORLD
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = r[1]
		cs.shape = bs
		sb.add_child(cs)
		node.add_child(sb)
		sb.global_position = r[0]
	if not airport_spawned:
		airport_spawned = true
		var spots := [["plane", Vector3(org.x - 14.0, 0.3, org.y + 52.0)], ["plane", Vector3(org.x + 14.0, 0.3, org.y + 28.0)],
			["jet", Vector3(org.x, 0.3, org.y + 52.0)], ["jet", Vector3(org.x + 12.0, 0.3, org.y + 52.0)],
			["rocket", Vector3(org.x - 35.0, 0.3, org.y - 10.0)], ["heli", Vector3(org.x + 32.0, 0.3, org.y + 45.0)]]
		for sp in spots:
			var v := _make_vehicle(sp[0])
			v.global_position = sp[1]
			v.rotation.y = 0.0
	prop_parent = self

func _make_vehicle(k: String) -> Car:
	var cols := ["ef4444", "3b82f6", "facc15", "22c55e", "f97316", "a855f7", "e5e7eb", "ec4899"]
	var col := Color(cols[randi() % cols.size()])
	var v: Car
	match k:
		"tank":
			v = Tank.new()
		"heli":
			v = Heli.new()
		"plane":
			v = Airplane.new()
			v.body_color = col
		"jet":
			v = Airplane.new()
			v.fighter = true
			v.body_color = col
		"rocket":
			v = SpaceRocket.new()
		_:
			v = Car.new()
			v.kind = k
			v.body_color = col
	v.arena = self
	add_child(v)
	cars.append(v)
	return v

const SPAWN_LIST := [
	["car", "Mașină", "Car"], ["moto", "Motocicletă", "Motorcycle"], ["bus", "Autobuz", "Bus"], ["truck", "TIR", "Truck"],
	["bike", "Bicicletă", "Bicycle"], ["scooter", "Trotinetă", "E-scooter"], ["carriage", "Căruță cu cai", "Horse carriage"],
	["tank", "Tanc", "Tank"], ["heli", "Elicopter cu rachete", "Rocket helicopter"], ["plane", "Avion de pasageri", "Airliner"],
	["jet", "Avion de luptă", "Fighter jet"], ["rocket", "Rachetă spațială", "Space rocket"], ["boat", "Barcă", "Boat"], ["kayak", "Caiac", "Kayak"],
	["jetpack", "Jetpack Iron Man (pornește/oprește)", "Iron Man jetpack (on/off)"], ["taxi", "Taxi", "Taxi"], ["police", "Mașină de poliție", "Police car"], ["ambulance", "Ambulanță", "Ambulance"], ["firetruck", "Pompieri", "Fire truck"],
	["kart", "Kart", "Go-kart"], ["sled", "Sanie", "Sled"], ["skate", "Skateboard", "Skateboard"], ["sports", "Mașină sport", "Sports car"], ["sports2", "Mașină sport 2", "Sports car 2"], ["suv2", "SUV", "SUV"], ["schoolbus", "Autobuz școlar", "School bus"], ["train", "Tren de mare viteză", "High-speed train"], ["viking", "Barcă vikingă", "Viking boat"], ["sailboat", "Velier", "Sailboat"], ["cruise", "Vapor de croazieră", "Cruise ship"], ["future", "Mașină de curse din viitor", "Future race car"], ["excavator", "Excavator", "Excavator"],
	["garbage", "Mașina de gunoi", "Garbage truck"], ["tractor", "Tractor", "Tractor"], ["race", "Mașină de curse", "Race car"], ["delivery", "Dubă de livrări", "Delivery van"],
]

func open_spawn() -> void:
	shop_open = true
	for ch in shop_box.get_children():
		ch.queue_free()
	var t := _lbl(30, Color("fbbf24"))
	t.text = tx("Garaj: alege un vehicul", "Garage: pick a vehicle")
	shop_box.add_child(t)
	var grid := GridContainer.new()
	grid.columns = 2
	for it in SPAWN_LIST:
		var b := Button.new()
		b.text = it[1] if Game.lang == "ro" else it[2]
		var k: String = it[0]
		b.pressed.connect(func():
			close_shop()
			_spawn_vehicle(k))
		grid.add_child(b)
	shop_box.add_child(grid)
	var cl := Button.new()
	cl.text = tx("Închide", "Close")
	cl.pressed.connect(close_shop)
	shop_box.add_child(cl)
	shop_panel.visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func open_map() -> void:
	shop_open = true
	for ch in shop_box.get_children():
		ch.queue_free()
	var t := _lbl(30, Color("fbbf24"))
	t.text = tx("Harta lumii (M)", "World map (M)")
	shop_box.add_child(t)
	var pp := player.global_position
	var mx := int(floor((pp.x + GRID / 2.0) / GRID)) + 3
	var mz := int(floor((pp.z + GRID / 2.0) / GRID)) + 2
	var names: Array = COUNTRIES_RO if Game.lang == "ro" else COUNTRIES_EN
	var grid := GridContainer.new()
	grid.columns = 7
	for z in 5:
		for x in 7:
			var l := Label.new()
			l.custom_minimum_size = Vector2(112, 52)
			l.text = ("📍 " if (x == mx and z == mz) else "") + str(names[z][x])
			l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			var sb := StyleBoxFlat.new()
			sb.bg_color = Color("ef4444") if (x == mx and z == mz) else Color("1e5a3a")
			sb.set_corner_radius_all(6)
			l.add_theme_stylebox_override("normal", sb)
			grid.add_child(l)
	shop_box.add_child(grid)
	var info := _lbl(16, Color("e2e8f0"))
	info.text = tx("Ești în: %s. Aeroportul e la est de orașul de start, circuitul de karting la vest, baza militară la nord-vest, parcul de energie la sud-est. Zboară cu avionul sau racheta ca să vezi toată lumea!", "You are in: %s. The airport is east of the start town, the kart circuit west, the military base north-west, the energy park south-east. Fly the plane or rocket to see the whole world!") % country_at(pp)
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.custom_minimum_size = Vector2(700, 0)
	shop_box.add_child(info)
	var cl := Button.new()
	cl.text = tx("Închide", "Close")
	cl.pressed.connect(close_shop)
	shop_box.add_child(cl)
	shop_panel.visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

var pets: Array = []

func _adopt_pet(want := "") -> void:
	var kinds := ["cat", "husky", "bunny", "fox", "panda", "lion", "tiger", "pig", "penguin", "monkey", "shiba", "horse"]
	var k: String = want if want != "" else kinds[rng.randi() % kinds.size()]
	var pt := Pet.new()
	pt.kind = k
	pt.arena = self
	add_child(pt)
	pt.global_position = player.global_position + Vector3(2, 0, 2)
	pets.append(pt)
	if pets.size() > 6:
		pets[0].queue_free()
		pets.remove_at(0)
	say(tx("Ai un nou prieten: ", "You got a new friend: ") + k + "!")

func _spawn_vehicle(k: String) -> void:
	var p := player
	if k == "jetpack":
		p.set_jet(not p.jet)
		say(tx("Jetpack ON! Spațiu = urci, Shift = viteză mare, Ctrl = cobori.", "Jetpack ON! Space = up, Shift = fast, Ctrl = down.") if p.jet else tx("Jetpack oprit.", "Jetpack off."))
		return
	if p.driving:
		say(tx("Coboară din vehicul mai întâi (Y).", "Get out of your vehicle first (Y)."))
		return
	var fwd := -p.cam.global_basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var pos := p.global_position + fwd * 9.0 + Vector3(0, 0.4, 0)
	if k in ["boat", "kayak", "viking", "sailboat", "cruise"]:
		var found := false
		for r in [10.0, 20.0, 35.0, 55.0, 80.0]:
			for i in 16:
				var a := TAU * i / 16.0
				var cand: Vector3 = p.global_position + Vector3(cos(a), 0, sin(a)) * r
				if is_water_at(cand + Vector3(0, 0.3, 0)):
					pos = Vector3(cand.x, -0.15, cand.z)
					found = true
					break
			if found:
				break
		if not found:
			say(tx("Nu e apă în apropiere pentru barcă.", "No water nearby for a boat."))
			return
	if k in ["plane", "jet", "rocket"]:
		pos += fwd * 8.0
	var v := _make_vehicle(k)
	v.global_position = pos
	v.rotation.y = atan2(-fwd.x, -fwd.z)
	spawned.append(v)
	while spawned.size() > 10:
		var old = spawned.pop_front()
		if is_instance_valid(old) and old.driver == null:
			old.queue_free()
	say(tx("Vehicul adus: ", "Vehicle spawned: ") + Game.pick(v.vname))

var _was_chute := false

func _update_counters(delta: float) -> void:
	var p := player
	if p.driving and p.car != null:
		var c: Car = p.car
		var sp := absf(c.speed)
		if c is Heli:
			stats["heli_t"] = stats.get("heli_t", 0.0) + delta
		if c is Airplane and c.fighter:
			stats["jet_t"] = stats.get("jet_t", 0.0) + delta
		if c is Tank:
			stats["tank_m"] = stats.get("tank_m", 0.0) + sp * delta
		if c.kind in ["police", "ambulance", "firetruck", "taxi", "delivery", "garbage"]:
			stats["service_m"] = stats.get("service_m", 0.0) + sp * delta
		if c.kind in ["race"]:
			stats["racecar_m"] = stats.get("racecar_m", 0.0) + sp * delta
		if c is Airplane or c is Heli:
			stats["fly"] = stats.get("fly", 0.0) + delta
		elif c is SpaceRocket:
			if c.global_position.y > 600.0:
				stats["space"] = stats.get("space", 0.0) + delta
		elif c.kind in ["boat", "kayak", "viking", "sailboat", "cruise"]:
			stats["sail"] = stats.get("sail", 0.0) + sp * delta
		elif c.kind in ["sled", "skate"]:
			stats["sled_m"] = stats.get("sled_m", 0.0) + sp * delta
		elif c.kind in ["moto", "bike", "scooter"]:
			stats["ride2"] = stats.get("ride2", 0.0) + sp * delta
		elif not (c is Tank):
			stats["drive"] = stats.get("drive", 0.0) + sp * delta
	if _was_chute and not p.chute and p.is_on_floor() and not p.driving:
		stat("chute")
	_was_chute = p.chute
	if p.jet and not p.driving and not p.is_on_floor():
		stats["jetfly"] = stats.get("jetfly", 0.0) + delta
	_update_events(delta)
	_update_rain(delta)
	Chatter.tick(delta, self)

# ---- ploaie ----
var rain_node: CPUParticles3D
var rain_t := 120.0
var raining := false

func _update_rain(delta: float) -> void:
	var p := player
	rain_t -= delta
	if rain_t <= 0.0:
		raining = not raining
		rain_t = rng.randf_range(40.0, 80.0) if raining else rng.randf_range(120.0, 240.0)
		if raining:
			say(tx("Începe să plouă.", "It starts to rain."))
	var want := raining and p.global_position.y < 200.0 and not p.auto_fp
	if want and rain_node == null:
		rain_node = CPUParticles3D.new()
		rain_node.amount = 900
		rain_node.lifetime = 0.9
		rain_node.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
		rain_node.emission_box_extents = Vector3(14, 0.5, 14)
		rain_node.direction = Vector3(0.1, -1, 0)
		rain_node.spread = 3.0
		rain_node.initial_velocity_min = 28.0
		rain_node.initial_velocity_max = 34.0
		rain_node.gravity = Vector3(0, -10, 0)
		var qm := QuadMesh.new()
		qm.size = Vector2(0.04, 1.1)
		rain_node.mesh = qm
		var rm := StandardMaterial3D.new()
		rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		rm.albedo_color = Color(0.8, 0.9, 1.0, 0.8)
		rm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		rm.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
		rain_node.material_override = rm
		rain_node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(rain_node)
	if rain_node != null:
		rain_node.emitting = want
		rain_node.global_position = p.global_position + Vector3(0, 12, 0)
		if not want and not raining:
			pass

# ---- evenimente: invazie de dinozauri, tornada ----
var dinos: Array = []
var _dino_t := 0.0
var tornado: Node3D
var race_cp: Node3D
var _torn_stat := 0.0

func _update_events(delta: float) -> void:
	var p := player
	dinos = dinos.filter(func(d): return is_instance_valid(d) and d.alive)
	if active_mission == "dino" and p.alive:
		_dino_t -= delta
		if _dino_t <= 0.0 and dinos.size() < 5:
			_dino_t = 3.0
			for i in 12:
				var a := rng.randf() * TAU
				var cand := p.global_position + Vector3(cos(a), 0, sin(a)) * rng.randf_range(35.0, 60.0)
				if is_land_pos(cand):
					var d := Creature.new()
					var rr := rng.randf()
					d.kind = "raptor" if rr < 0.55 else ("trice" if rr < 0.8 else "trex")
					d.arena = self
					add_child(d)
					d.global_position = Vector3(cand.x, 0.5, cand.z)
					dinos.append(d)
					say(tx("Dinozauri! Elimină-i!", "Dinosaurs! Take them out!"))
					break
	elif active_mission != "dino":
		for d in dinos:
			if d.global_position.distance_to(p.global_position) > 90.0:
				d.queue_free()
	# zombi (misiune)
	zombies = zombies.filter(func(d): return is_instance_valid(d) and d.alive)
	if active_mission == "zombie" and p.alive:
		_zomb_t -= delta
		if _zomb_t <= 0.0 and zombies.size() < 6:
			_zomb_t = 2.5
			for i in 12:
				var a := rng.randf() * TAU
				var cand := p.global_position + Vector3(cos(a), 0, sin(a)) * rng.randf_range(25.0, 45.0)
				if is_land_pos(cand):
					var z := Creature.new()
					z.kind = "zombie"
					z.arena = self
					add_child(z)
					z.global_position = Vector3(cand.x, 0.5, cand.z)
					zombies.append(z)
					break
	elif active_mission != "zombie":
		for z in zombies:
			if z.global_position.distance_to(p.global_position) > 70.0:
				z.queue_free()
	# cursa: puncte de control
	if active_mission == "race" and p.alive:
		if race_cp == null:
			for i in 20:
				var a3 := rng.randf() * TAU
				var cand2 := p.global_position + Vector3(cos(a3), 0, sin(a3)) * rng.randf_range(70.0, 130.0)
				if is_land_pos(cand2):
					race_cp = Node3D.new()
					CharacterBuilder.cyl(race_cp, 3.0, 40.0, Color(0.2, 1.0, 0.4, 0.4), Vector3(0, 20, 0))
					CharacterBuilder.cyl(race_cp, 6.0, 0.4, Color(0.2, 1.0, 0.4, 0.7), Vector3(0, 0.3, 0))
					add_child(race_cp)
					race_cp.global_position = Vector3(cand2.x, 0.0, cand2.z)
					break
		elif Vector2(race_cp.global_position.x - p.global_position.x, race_cp.global_position.z - p.global_position.z).length() < 9.0:
			stat("checkpoint")
			Game.play_ui("good")
			race_cp.queue_free()
			race_cp = null
	elif race_cp != null:
		race_cp.queue_free()
		race_cp = null
	# tornada
	if active_mission == "tornado" and p.alive:
		if tornado == null:
			tornado = _make_tornado()
			add_child(tornado)
			var a2 := rng.randf() * TAU
			tornado.global_position = p.global_position + Vector3(cos(a2), 0, sin(a2)) * 70.0
			say(tx("Tornadă! Fugi!", "Tornado! Run!"))
		var tp := tornado.global_position
		var to := p.global_position - tp
		to.y = 0.0
		var dist := to.length()
		tornado.global_position += (-to.normalized()) * 4.8 * delta
		tornado.global_position.y = 0.0
		tornado.rotation.y += delta * 6.0
		if dist < 16.0 and not p.driving:
			p.global_position += (-to.normalized()) * 6.0 * delta
			p.velocity.y = maxf(p.velocity.y, 4.0)
			if dist < 7.0:
				p.take_damage(10.0 * delta, null)
		if p.driving and p.car != null and dist < 14.0:
			p.car.take_damage(25.0 * delta, null)
		_torn_stat += delta
		if _torn_stat >= 1.0:
			_torn_stat -= 1.0
			stat("tornado")
		if dist > 140.0:
			tornado.global_position = p.global_position + to.normalized() * 70.0
	elif tornado != null:
		tornado.queue_free()
		tornado = null

func _make_tornado() -> Node3D:
	var t := Node3D.new()
	for i in 9:
		var r := 1.2 + i * 1.5
		var m := MeshInstance3D.new()
		var cy := CylinderMesh.new()
		cy.top_radius = r + 1.5
		cy.bottom_radius = r
		cy.height = 4.5
		cy.radial_segments = 10
		m.mesh = cy
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.32, 0.34, 0.38, 0.72)
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.material_override = mat
		m.position = Vector3(sin(i * 0.9) * 0.6, 2.2 + i * 4.3, 0)
		m.rotation.y = i * 0.7
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		t.add_child(m)
	return t

# ---- spatiu: planeta, soare, luna, meteoriti ----
var space_root: Node3D
var earth_mi: MeshInstance3D
var sun_mi: MeshInstance3D
var moon_big: MeshInstance3D
var meteors: Array = []
var _met_t := 0.0

func _build_space() -> void:
	space_root = Node3D.new()
	add_child(space_root)
	# Pamantul: ocean + continente din zgomot
	var n := FastNoiseLite.new()
	n.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n.frequency = 0.012
	n.seed = 21
	var img := Image.create(256, 128, false, Image.FORMAT_RGB8)
	for x in 256:
		for y in 128:
			var v := n.get_noise_2d(x, y)
			var lat := absf(float(y) / 128.0 - 0.5) * 2.0
			var col: Color
			if lat > 0.86:
				col = Color("f4f8fb")
			elif v > 0.08:
				col = Color("3f8f3a") if v < 0.35 else Color("8a7d4a")
			else:
				col = Color("1d5fb4").lerp(Color("2a7fd6"), clampf(v + 0.5, 0.0, 1.0))
			img.set_pixel(x, y, col)
	var em := StandardMaterial3D.new()
	em.albedo_texture = ImageTexture.create_from_image(img)
	em.roughness = 0.9
	em.disable_fog = true
	earth_mi = MeshInstance3D.new()
	var es := SphereMesh.new()
	es.radius = 700.0
	es.height = 1400.0
	es.radial_segments = 32
	es.rings = 16
	earth_mi.mesh = es
	earth_mi.material_override = em
	earth_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	space_root.add_child(earth_mi)
	# atmosfera
	var at := MeshInstance3D.new()
	var asp := SphereMesh.new()
	asp.radius = 730.0
	asp.height = 1460.0
	asp.radial_segments = 32
	asp.rings = 16
	at.mesh = asp
	var am := StandardMaterial3D.new()
	am.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	am.albedo_color = Color(0.4, 0.7, 1.0, 0.18)
	am.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	am.disable_fog = true
	at.material_override = am
	at.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	earth_mi.add_child(at)
	sun_mi = MeshInstance3D.new()
	var ss := SphereMesh.new()
	ss.radius = 140.0
	ss.height = 280.0
	sun_mi.mesh = ss
	var sm := StandardMaterial3D.new()
	sm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sm.albedo_color = Color("fff3b0")
	sm.disable_fog = true
	sun_mi.material_override = sm
	sun_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	space_root.add_child(sun_mi)
	moon_big = MeshInstance3D.new()
	var ms := SphereMesh.new()
	ms.radius = 160.0
	ms.height = 320.0
	moon_big.mesh = ms
	var mm := StandardMaterial3D.new()
	mm.albedo_color = Color("b8b8b4")
	mm.roughness = 1.0
	mm.disable_fog = true
	moon_big.material_override = mm
	moon_big.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	space_root.add_child(moon_big)
	space_root.visible = false

func _update_space(delta: float) -> void:
	if space_root == null:
		return
	var alt := player.global_position.y
	var sp := clampf((alt - 300.0) / 400.0, 0.0, 1.0)
	space_root.visible = sp > 0.02
	if space_root.visible:
		space_root.global_position = player.global_position
		earth_mi.position = Vector3(300.0, -1300.0 - clampf(alt - 600.0, 0.0, 1500.0) * 0.3, -500.0)
		earth_mi.rotation.y += delta * 0.01
		sun_mi.position = sun_light.global_basis.z * 3300.0 + Vector3(0, 1200.0, 0)
		moon_big.position = Vector3(-1500.0, 700.0, -2200.0)
	# meteoriti
	meteors = meteors.filter(func(m): return is_instance_valid(m))
	if alt > 500.0:
		_met_t -= delta
		if _met_t <= 0.0 and meteors.size() < 8:
			_met_t = 1.5
			var m := Meteor.new()
			m.arena = self
			add_child(m)
			var a := randf() * TAU
			var ref: Vector3 = player.car.global_position if player.driving and player.car != null else player.global_position
			m.global_position = ref + Vector3(cos(a) * randf_range(60.0, 170.0), randf_range(-30.0, 60.0), sin(a) * randf_range(60.0, 170.0))
			meteors.append(m)
	for m in meteors:
		if alt < 400.0 or m.global_position.distance_to(player.global_position) > 380.0:
			m.queue_free()

func _update_indoors() -> void:
	var p := player
	if p.driving:
		return
	var q := PhysicsRayQueryParameters3D.create(p.global_position + Vector3(0, 1.8, 0), p.global_position + Vector3(0, 14.0, 0), Game.L_WORLD, [p.get_rid()])
	var rr := get_world_3d().direct_space_state.intersect_ray(q)
	var inside: bool = not rr.is_empty() and rr.collider.has_meta("building")
	if inside and not p.first_person:
		p.set_view(true)
		p.auto_fp = true
	elif not inside and p.auto_fp:
		p.set_view(false)
		p.auto_fp = false

func _update_loc() -> void:
	var p := player
	var pos: Vector3 = p.car.global_position if p.driving and p.car != null else p.global_position
	var s := tx("Locație: ", "Location: ") + country_at(pos)
	if pos.y > 3.0 or (p.driving and (p.car is Airplane or p.car is Heli or p.car is SpaceRocket)):
		s += "  ·  " + tx("alt. ", "alt. ") + "%d m" % int(pos.y)
	if p.driving and p.car != null:
		s += "  ·  %d km/h" % int(absf(p.car.speed) * 3.6)
		s += "  ·  " + tx("reglaj viteză %d%% (- / +)", "speed limit %d%% (- / +)") % int(round(Game.speed_mult * 100.0))
	loc_label.text = s
	if pos.y > 600.0:
		loc_label.text += "  ·  " + tx("SPAȚIU", "SPACE")

var beds: Array = []
var time_label: Label
var sleep_fade: ColorRect
var hud_w := {}
var win_mat: StandardMaterial3D
var _cars_t := 2.0
var traffic: Array = []
var seabed: StaticBody3D
var water_mi: MeshInstance3D
var chunks := {}
var chunk_queue: Array = []
var chunk_t := 0.0
var active_mission := ""
var mission_base := 0.0
var done_missions: Array = []
var _dmg_acc := 0.0
var _mats := {}

func tx(ro: String, en: String) -> String:
	return ro if Game.lang == "ro" else en

func item_name(k: String) -> String:
	return Game.pick(ITEM_NAMES[k])

func _ready() -> void:
	prop_parent = self
	world_id = cfg.get("world", "island")
	theme = WORLD_THEMES[world_id]
	rng.seed = hash(world_id)
	survival = true
	time_left = 1.0e9
	kill_limit = 99999
	shop_pos = {"island": Vector3(0, 0, -14), "wild": Vector3(-24, 0, 0), "town": Vector3(12, 0, -12)}[world_id]
	_build_env()
	_build_sky()
	_build_space()
	_build_terrain()
	_build_props_world()
	_build_shop()
	_build_service()
	if world_id == "wild":
		_build_mountain()
	player = Player.new()
	player.setup(self, Game.player_name, Game.look)
	add_child(player)
	fighters.append(player)
	player.global_position = random_spawn()
	player.equip(1)
	quiz_pool = QuizData.QS.duplicate()
	quiz_pool.shuffle()
	orb_t = 25.0
	_spawn_creatures()
	_spawn_vehicles()
	if world_id == "town":
		_spawn_traffic()
	var HudScript = load("res://scripts/hud.gd")
	hud = HudScript.new()
	hud.arena = self
	add_child(hud)
	_build_ui()
	_build_airport_sign()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_load_save()
	var st := Timer.new()
	st.wait_time = 20.0
	st.autostart = true
	st.timeout.connect(_save_game)
	add_child(st)
	hud.show_center(tx("T la magazin (acolo primești misiuni), F cuțit, 0 pumni, M harta, C mănâncă, X bea, B construiește", "T shop (get missions there), F knife, 0 fists, M map, C eat, X drink, B build"), 8.0)

# ---------- salvare ----------
func _save_path() -> String:
	return "user://world_%s.json" % world_id

var _last_pos := Vector3.ZERO

func _save_game() -> void:
	if player == null or not is_instance_valid(player):
		return
	if player.is_inside_tree():
		_last_pos = player.global_position
	elif _last_pos == Vector3.ZERO:
		return
	var bl: Array = []
	for cell in blocks:
		var b = blocks[cell]
		if is_instance_valid(b):
			bl.append([cell.x, cell.y, cell.z, str(b.get_meta("block", "wood"))])
	var data := {"coins": coins, "inv": inv, "done": done_missions, "owned": owned, "blocks": bl,
		"hunger": hunger, "thirst": thirst, "stats": stats, "pos": [_last_pos.x, _last_pos.y, _last_pos.z]}
	var f := FileAccess.open(_save_path(), FileAccess.WRITE)
	if f != null:
		f.store_string(JSON.stringify(data))
		f.close()

func _load_save() -> void:
	if not FileAccess.file_exists(_save_path()):
		return
	var f := FileAccess.open(_save_path(), FileAccess.READ)
	if f == null:
		return
	var d = JSON.parse_string(f.get_as_text())
	f.close()
	if not (d is Dictionary):
		return
	coins = int(d.get("coins", coins))
	for k in d.get("inv", {}):
		if inv.has(k):
			inv[k] = int(d["inv"][k])
	done_missions = d.get("done", [])
	owned = d.get("owned", {})
	hunger = float(d.get("hunger", 100.0))
	thirst = float(d.get("thirst", 100.0))
	stats = d.get("stats", {})
	if owned.get("armor", false):
		player.max_hp = 150.0
		player.hp = 150.0
	if owned.get("boots", false):
		player.base_speed = 8.0
	if owned.get("dmg2", false):
		player.dmg_mult = 1.6
	elif owned.get("dmg1", false):
		player.dmg_mult = 1.25
	for b in d.get("blocks", []):
		_put_block(Vector3i(int(b[0]), int(b[1]), int(b[2])), str(b[3]), false, true)
	var ps = d.get("pos", null)
	if ps is Array and ps.size() == 3:
		player.global_position = Vector3(float(ps[0]), float(ps[1]) + 0.5, float(ps[2]))

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_PREDELETE:
		pass

func _exit_tree() -> void:
	_save_game()
	super._exit_tree()

# ---------- teren ----------
func _mat(c: Color) -> StandardMaterial3D:
	return CharacterBuilder.mat(c)

func _slab(r: Rect2, top: float, thick: float, color: Color, textured := false) -> void:
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(r.size.x, thick, r.size.y)
	cs.shape = bs
	body.add_child(cs)
	body.position = Vector3(r.get_center().x, top - thick / 2.0, r.get_center().y)
	(prop_parent if prop_parent != null else self).add_child(body)
	var side := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = Vector3(r.size.x, thick - 0.02, r.size.y)
	side.mesh = bm
	side.material_override = _mat(Color("c9b27c") if textured else color)
	side.position.y = -0.01
	body.add_child(side)
	var pm := PlaneMesh.new()
	pm.size = r.size
	var top_mi := MeshInstance3D.new()
	top_mi.mesh = pm
	top_mi.position.y = thick / 2.0
	if textured:
		var m := StandardMaterial3D.new()
		m.albedo_texture = _noise_tex()
		m.albedo_color = Color(theme.floor_a).lerp(Color(theme.floor_b), 0.5)
		m.uv1_scale = Vector3(r.size.x / 7.0, r.size.y / 7.0, 1)
		m.roughness = 0.95
		top_mi.material_override = m
	else:
		top_mi.material_override = _mat(color)
	body.add_child(top_mi)

var _ntex: ImageTexture
var _wall_mats := {}

func _noise_tex() -> ImageTexture:
	if _ntex != null:
		return _ntex
	var n := FastNoiseLite.new()
	n.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n.frequency = 0.045
	n.seed = 11
	var n2 := FastNoiseLite.new()
	n2.noise_type = FastNoiseLite.TYPE_CELLULAR
	n2.frequency = 0.25
	n2.seed = 5
	var img := n.get_seamless_image(128, 128)
	var img2 := n2.get_seamless_image(128, 128)
	var out := Image.create(128, 128, true, Image.FORMAT_RGB8)
	for x in 128:
		for y in 128:
			var a: float = img.get_pixel(x, y).r
			var b: float = img2.get_pixel(x, y).r
			var v := 0.72 + a * 0.2 + b * 0.1
			out.set_pixel(x, y, Color(v, v, v))
	out.generate_mipmaps()
	_ntex = ImageTexture.create_from_image(out)
	return _ntex

func _wall_mat(c: Color) -> StandardMaterial3D:
	var key := c.to_html()
	if _wall_mats.has(key):
		return _wall_mats[key]
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	var tex_path := "res://assets/textures/asphalt.jpg" if key == "52525b" else "res://assets/textures/concrete.jpg"
	var tex = load(tex_path)
	m.albedo_texture = tex if tex != null else _noise_tex()
	if key == "52525b" and tex != null:
		m.albedo_color = Color(0.85, 0.85, 0.85)
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(0.25, 0.25, 0.25)
	m.roughness = 0.85
	_wall_mats[key] = m
	return m

func _build_terrain() -> void:
	match world_id:
		"island":
			land_rects = [Rect2(-32, -32, 64, 64)]
		"wild":
			land_rects = [Rect2(-70, -70, 84, 140), Rect2(48, -70, 22, 140), Rect2(14, -70, 34, 58), Rect2(14, 20, 34, 50)]
		"town":
			land_rects = [Rect2(-70, -70, 140, 92), Rect2(-70, 22, 22, 48), Rect2(-22, 22, 92, 48), Rect2(-48, 48, 26, 22)]
	seabed = StaticBody3D.new()
	seabed.collision_layer = Game.L_WORLD
	var sbc := CollisionShape3D.new()
	var sbs := BoxShape3D.new()
	sbs.size = Vector3(700, 1, 700)
	sbc.shape = sbs
	seabed.add_child(sbc)
	seabed.position.y = -5.5
	add_child(seabed)
	var sbm := MeshInstance3D.new()
	var sbp := PlaneMesh.new()
	sbp.size = Vector2(700, 700)
	sbm.mesh = sbp
	sbm.material_override = _mat(Color("d8c48a"))
	sbm.position.y = 0.5
	seabed.add_child(sbm)
	for r: Rect2 in land_rects:
		_slab(r, 0.0, 5.0, Color(theme.floor_a), true)
	# apa
	water_mi = MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(1400, 1400)
	water_mi.mesh = pm
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.1, 0.5, 0.72, 0.6)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.roughness = 0.05
	m.metallic = 0.3
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	water_mi.material_override = m
	water_mi.position.y = WATER_Y
	water_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(water_mi)
	if world_id == "town":
		for i in [-1, 1]:
			CharacterBuilder.box(self, Vector3(W_HALF * 2, 0.04, 7.0), Color("52525b"), Vector3(0, 0.03, 0)).material_override = _wall_mat(Color("52525b"))
			break
		CharacterBuilder.box(self, Vector3(7.0, 0.04, 92.0), Color("52525b"), Vector3(0, 0.03, -24.0)).material_override = _wall_mat(Color("52525b"))
		CharacterBuilder.box(self, Vector3(W_HALF * 2, 0.045, 0.3), Color("fde047"), Vector3(0, 0.05, 0))

func on_land(p: Vector3, margin := 0.0) -> bool:
	if absf(p.x) <= W_HALF and absf(p.z) <= W_HALF:
		for r: Rect2 in land_rects:
			if r.grow(-margin).has_point(Vector2(p.x, p.z)):
				return true
		return false
	return world_id != "island"

func is_water_at(p: Vector3) -> bool:
	return p.y < WATER_Y + 0.3 and not on_land(p)

func is_land_pos(p: Vector3) -> bool:
	return on_land(p, 1.5)

func random_water_point() -> Vector3:
	for i in 40:
		var p := Vector3(rng.randf_range(-W_HALF + 4, W_HALF - 4), rng.randf_range(-4.0, -1.4), rng.randf_range(-W_HALF + 4, W_HALF - 4))
		if is_water_at(p) and is_water_at(p + Vector3(0, 0, 3)):
			return p
	return Vector3(W_HALF - 6, -2.0, W_HALF - 6)

func random_land_point_near(from: Vector3, radius: float) -> Vector3:
	for i in 20:
		var p := from + Vector3(rng.randf_range(-radius, radius), 0, rng.randf_range(-radius, radius))
		if is_land_pos(p) and p.distance_to(shop_pos) > 6.0:
			return Vector3(p.x, 0.2, p.z)
	return from

func random_spawn() -> Vector3:
	if world_id == "town":
		return Vector3(rng.randf_range(2.0, 14.0), 0.2, rng.randf_range(-2.5, 2.5))
	return shop_pos + Vector3(rng.randf_range(-4, 4), 0.2, rng.randf_range(7.0, 10.0))

# ---------- recuzite ----------
func _build_props_world() -> void:
	var kinds: Array = theme.props
	var fixed: Array = []
	if world_id == "town":
		_build_school(school_c)
		fixed = [[Vector2(27, -27), 0.0, "lidl"], [Vector2(-27, -27), 0.0, "kaufland"], [Vector2(27, 27), PI, "dedeman"], [Vector2(-45, 27), PI, "gym"], [Vector2(45, 27), PI, "petshop"], [school_c, 0.0, ""]]
		for fs in fixed:
			if fs[2] != "":
				Places.build_store(self, fs[0], fs[1], fs[2])
	var step := 9.0 if world_id != "town" else 16.0
	var x := -W_HALF + 6.0
	while x < W_HALF - 4.0:
		var z := -W_HALF + 6.0
		while z < W_HALF - 4.0:
			var c := Vector2(x + rng.randf_range(-2, 2), z + rng.randf_range(-2, 2))
			var okc := on_land(Vector3(c.x, 0, c.y), 4.0) and Vector2(c.x - shop_pos.x, c.y - shop_pos.z).length() > 14.0 and (world_id != "wild" or Vector2(c.x - mt_pos.x, c.y - mt_pos.z).length() > 40.0)
			if world_id == "town" and (absf(c.x) < 8.0 or absf(c.y) < 8.0):
				okc = false
			for fs in fixed:
				if c.distance_to(fs[0]) < 15.0:
					okc = false
			if okc and rng.randf() < 0.8:
				var kind: String = kinds[rng.randi() % kinds.size()]
				if (world_id == "town" and kind == "building") or (world_id != "town" and kind == "tree" and rng.randf() < 0.04):
					var fl := (1 + rng.randi() % 3 if rng.randf() < 0.6 else 3 + rng.randi() % 4) if world_id == "town" else 1
					var yaw := 0.0
					if world_id == "town":
						if absf(c.y) >= absf(c.x):
							yaw = PI if c.y > 0 else 0.0
						else:
							yaw = -PI / 2 if c.x > 0 else PI / 2
					_build_enterable(c, fl, yaw)
					z += step
					continue
				var p := _make_prop(kind)
				var body := _add_prop(p.v, c, p.half, p.h)
				if kind in ["tree", "pine"]:
					body.set_meta("harvest", {"kind": "wood", "hp": 4, "qty": 5})
				elif kind == "rock":
					body.set_meta("harvest", {"kind": "stone", "hp": 4, "qty": 4})
			z += step
		x += step

func _wbox(body: StaticBody3D, size: Vector3, pos: Vector3, color: Color, solid := true, emissive := false) -> void:
	if size.x <= 0.01 or size.y <= 0.01 or size.z <= 0.01:
		return
	if solid:
		var cs := CollisionShape3D.new()
		var bs := BoxShape3D.new()
		bs.size = size
		cs.shape = bs
		cs.position = pos
		body.add_child(cs)
	var mi := CharacterBuilder.box(body, size, color, pos, Vector3.ZERO, emissive)
	if not emissive and size.y > 2.0:
		mi.material_override = _wall_mat(color)

func _furnish(body: StaticBody3D, f: int, H: float) -> void:
	var y0 := f * H + (0.1 if f == 0 else 0.15)
	var B := CharacterBuilder
	var pal := [Color("7c3aed"), Color("0f766e"), Color("b45309"), Color("be123c"), Color("1d4ed8")]
	var c: Color = pal[(f + rng.randi()) % pal.size()]
	var wood := Color("8b5a2b")
	# covor
	B.box(body, Vector3(3.4, 0.03, 2.6), c.lightened(0.35), Vector3(0, y0 + 0.02, -0.6))
	# canapea
	_wbox(body, Vector3(2.4, 0.5, 0.9), Vector3(0, y0 + 0.25, 0.2), c)
	_wbox(body, Vector3(2.4, 0.55, 0.2), Vector3(0, y0 + 0.55, 0.7), c.darkened(0.2))
	for sx in [-1.2, 1.2]:
		_wbox(body, Vector3(0.2, 0.35, 0.9), Vector3(sx, y0 + 0.5, 0.2), c.darkened(0.2))
	# masa
	_wbox(body, Vector3(1.2, 0.4, 0.7), Vector3(0, y0 + 0.2, -1.5), wood)
	# TV
	_wbox(body, Vector3(2.0, 0.5, 0.5), Vector3(0, y0 + 0.25, -4.5), wood.darkened(0.3))
	B.box(body, Vector3(1.4, 0.8, 0.07), Color("0f172a"), Vector3(0, y0 + 0.95, -4.55))
	B.box(body, Vector3(1.3, 0.7, 0.02), Color("38bdf8"), Vector3(0, y0 + 0.95, -4.5), Vector3.ZERO, true)
	# pat (stanga) cu perna
	var bm := Node3D.new()
	bm.position = Vector3(-4.3, y0 + 0.5, 3.4)
	body.add_child(bm)
	beds.append(bm)
	_wbox(body, Vector3(2.0, 0.45, 2.4), Vector3(-4.3, y0 + 0.22, 3.4), wood)
	_wbox(body, Vector3(1.9, 0.2, 2.2), Vector3(-4.3, y0 + 0.55, 3.4), Color("f1f5f9"))
	B.box(body, Vector3(0.9, 0.12, 0.5), Color("fde68a"), Vector3(-4.3, y0 + 0.72, 2.6))
	# bucatarie (dreapta, spate)
	_wbox(body, Vector3(1.0, 0.9, 1.6), Vector3(5.0, y0 + 0.45, -3.9), Color("e5e7eb"))
	B.box(body, Vector3(1.02, 0.05, 1.62), Color("475569"), Vector3(5.0, y0 + 0.92, -3.9))
	_wbox(body, Vector3(0.8, 1.8, 0.8), Vector3(4.9, y0 + 0.9, -2.5), Color("cbd5e1"))
	# plante si lampa
	for px in [-2.0, 2.0]:
		B.cyl(body, 0.22, 0.4, Color("b45309"), Vector3(px, y0 + 0.2, 4.35))
		B.sphere(body, 0.4, Color("16a34a"), Vector3(px, y0 + 0.75, 4.35))
	B.cyl(body, 0.03, 1.6, Color("52525b"), Vector3(2.0, y0 + 0.8, 0.4))
	B.sphere(body, 0.2, Color("fde68a"), Vector3(2.0, y0 + 1.7, 0.4)).material_override = CharacterBuilder.mat(Color("fde68a"), true)
	# tablouri
	B.box(body, Vector3(1.4, 0.9, 0.05), Color("3b3b3b"), Vector3(-0.2, y0 + 1.9, -4.78))
	B.box(body, Vector3(1.25, 0.75, 0.02), c.lightened(0.2), Vector3(-0.2, y0 + 1.9, -4.75))

func _win(body: Node3D, size: Vector3, pos: Vector3) -> void:
	if win_mat == null:
		win_mat = StandardMaterial3D.new()
		win_mat.albedo_color = Color("79b8e6")
		win_mat.roughness = 0.15
		win_mat.metallic = 0.4
		win_mat.emission_enabled = true
		win_mat.emission = Color("ffe9a8")
		win_mat.emission_energy_multiplier = 0.1
	var fr := CharacterBuilder.box(body, size + Vector3(0.16, 0.16, 0.0), Color("f1f5f9"), pos + Vector3(0, 0, sign(pos.z) * -0.03))
	fr.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var g := CharacterBuilder.box(body, size, Color.WHITE, pos)
	g.material_override = win_mat
	g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

var school_c := Vector2(-27.0, 27.0)

func in_school(p: Vector3) -> bool:
	return world_id == "town" and absf(p.x - school_c.x) < 6.6 and absf(p.z - school_c.y) < 5.6 and p.y < 8.0

var _school_msg_t := 0.0

func weapons_blocked(f) -> bool:
	if f != player or not in_school(f.global_position):
		return false
	if Time.get_ticks_msec() / 1000.0 - _school_msg_t > 3.0:
		_school_msg_t = Time.get_ticks_msec() / 1000.0
		say(tx("În școală nu se folosesc armele și nu ne batem!", "No weapons or fighting in school!"))
	return true

func _build_school(c: Vector2) -> void:
	_build_enterable(c, 2, PI)
	var sign_l := Label3D.new()
	sign_l.text = tx("ȘCOALA", "SCHOOL")
	sign_l.font_size = 140
	sign_l.pixel_size = 0.012
	sign_l.outline_size = 20
	sign_l.modulate = Color("fde047")
	sign_l.rotation.y = PI
	sign_l.position = Vector3(c.x, 7.4, c.y - 5.3)
	(prop_parent if prop_parent != null else self).add_child(sign_l)
	var bd := CharacterBuilder.box(prop_parent if prop_parent != null else self, Vector3(5.0, 1.6, 0.06), Color("14532d"), Vector3(c.x, 1.9, c.y + 4.6))
	var lb := Label3D.new()
	lb.text = tx("T: lecție (întrebare)", "T: lesson (question)")
	lb.font_size = 56
	lb.pixel_size = 0.01
	lb.outline_size = 8
	lb.rotation.y = PI
	lb.position = Vector3(c.x, 1.9, c.y + 4.55)
	(prop_parent if prop_parent != null else self).add_child(lb)

var glow_mat: StandardMaterial3D

func _street_props(node: Node3D, org: Vector2) -> void:
	var bol = load("res://assets/street/Prop_Bollard.gltf")
	var pla = load("res://assets/street/Prop_Planter_Single.gltf")
	if bol == null or pla == null:
		return
	var t := -56.0
	var i := 0
	while t <= 56.0:
		if absf(t) > 10.0:
			for axis in 2:
				for side in [-4.1, 4.1]:
					var pos := Vector3(org.x + side, 0, org.y + t) if axis == 0 else Vector3(org.x + t, 0, org.y + side)
					var planter := i % 3 == 0
					var n: Node3D = (pla if planter else bol).instantiate()
					n.position = pos
					if planter:
						n.scale = Vector3(1.6, 1.6, 1.6)
						n.rotation.y = 0.0 if axis == 0 else PI / 2
					node.add_child(n)
					var sb := StaticBody3D.new()
					sb.collision_layer = Game.L_WORLD
					var cs := CollisionShape3D.new()
					var bs := BoxShape3D.new()
					bs.size = Vector3(1.2, 1.0, 1.2) if planter else Vector3(0.3, 0.9, 0.3)
					cs.shape = bs
					cs.position.y = 0.5
					sb.add_child(cs)
					node.add_child(sb)
					sb.position = pos
		t += 9.0
		i += 1

func _street_lamps(node: Node3D, org: Vector2) -> void:
	if glow_mat == null:
		glow_mat = StandardMaterial3D.new()
		glow_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		glow_mat.albedo_color = Color(1.0, 0.9, 0.55, 0.0)
		glow_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		glow_mat.disable_fog = true
	var B := CharacterBuilder
	var pole := Color("3f3f46")
	var i := 0
	var t := -60.0
	while t <= 60.0:
		if absf(t) > 8.0:
			var side := 4.6 if i % 2 == 0 else -4.6
			for axis in 2:
				var pos := Vector3(org.x + side, 0, org.y + t) if axis == 0 else Vector3(org.x + t, 0, org.y + side)
				var sb := StaticBody3D.new()
				sb.collision_layer = Game.L_WORLD
				var cs := CollisionShape3D.new()
				var bs := CylinderShape3D.new()
				bs.radius = 0.15
				bs.height = 5.0
				cs.shape = bs
				cs.position.y = 2.5
				sb.add_child(cs)
				B.cyl(sb, 0.08, 5.0, pole, Vector3(0, 2.5, 0))
				var arm := 0.9 if side < 0.0 else -0.9
				if axis == 0:
					B.box(sb, Vector3(0.9, 0.08, 0.08), pole, Vector3(arm * 0.5, 5.0, 0))
					var head := B.sphere(sb, 0.28, Color.WHITE, Vector3(arm, 4.9, 0), Vector3(1, 0.6, 1))
					head.material_override = win_mat if win_mat != null else B.mat(Color("fde68a"), true)
					var g := MeshInstance3D.new()
					var gm := CylinderMesh.new()
					gm.top_radius = 5.0
					gm.bottom_radius = 5.0
					gm.height = 0.02
					g.mesh = gm
					g.material_override = glow_mat
					g.position = Vector3(arm * 1.0, -pos.y + 0.07, 0)
					g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
					sb.add_child(g)
				else:
					B.box(sb, Vector3(0.08, 0.08, 0.9), pole, Vector3(0, 5.0, arm * 0.5))
					var head2 := B.sphere(sb, 0.28, Color.WHITE, Vector3(0, 4.9, arm), Vector3(1, 0.6, 1))
					head2.material_override = win_mat if win_mat != null else B.mat(Color("fde68a"), true)
					var g2 := MeshInstance3D.new()
					var gm2 := CylinderMesh.new()
					gm2.top_radius = 5.0
					gm2.bottom_radius = 5.0
					gm2.height = 0.02
					g2.mesh = gm2
					g2.material_override = glow_mat
					g2.position = Vector3(0, 0.07, arm * 1.0)
					g2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
					sb.add_child(g2)
				node.add_child(sb)
				sb.global_position = pos
		t += 22.0
		i += 1

func _build_enterable(center: Vector2, floors: int, yaw: float, store_kind := "") -> void:
	var W := 12.0
	var D := 10.0
	var H := 3.2
	var T := 0.4
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	body.position = Vector3(center.x, 0, center.y)
	body.rotation.y = yaw
	body.set_meta("building", true)
	body.add_to_group("building")
	if store_kind != "":
		stores.append({"node": body, "c": center, "yaw": yaw, "kind": store_kind})
	(prop_parent if prop_parent != null else self).add_child(body)
	var wall_cols := ["d6c7a1", "c9a8a0", "a8b8c9", "b9c9a8", "d9b38c", "e7e1d6", "b4745a"]
	var wc := Color(wall_cols[rng.randi() % wall_cols.size()])
	var floor_c := Color("8b6f47")
	var total := H * floors
	var wh := total + (1.2 if floors > 1 else 0.0)
	# pereti spate si laterali (inalti cat cladirea + parapet)
	_wbox(body, Vector3(W, wh, T), Vector3(0, wh / 2, -D / 2), wc)
	_wbox(body, Vector3(T, wh, D), Vector3(-W / 2, wh / 2, 0), wc.darkened(0.05))
	_wbox(body, Vector3(T, wh, D), Vector3(W / 2, wh / 2, 0), wc.darkened(0.05))
	# perete fata cu usa (parter)
	var door_w := 2.4
	var side := (W - door_w) / 2.0
	_wbox(body, Vector3(side, H, T), Vector3(-(door_w / 2 + side / 2), H / 2, D / 2), wc)
	_wbox(body, Vector3(side, H, T), Vector3(door_w / 2 + side / 2, H / 2, D / 2), wc)
	_wbox(body, Vector3(door_w, H - 2.6, T), Vector3(0, 2.6 + (H - 2.6) / 2, D / 2), wc)
	# fata etaje
	if floors > 1:
		_wbox(body, Vector3(W, wh - H, T), Vector3(0, H + (wh - H) / 2, D / 2), wc)
	# acoperis (casa: placa plina; bloc: acoperisul e ultima placa cu scara)
	if floors == 1:
		_wbox(body, Vector3(W + 0.6, 0.4, D + 0.6), Vector3(0, total + 0.2, 0), Color("7f1d1d"))
		_wbox(body, Vector3(W + 0.2, 0.5, D + 0.2), Vector3(0, total + 0.65, 0), Color("991b1b"), false)
	else:
		# cornisa
		_wbox(body, Vector3(W + 0.5, 0.25, D + 0.5), Vector3(0, wh + 0.12, 0), wc.lightened(0.25), false)
	# soclu
	_wbox(body, Vector3(W + 0.2, 0.5, D + 0.2), Vector3(0, 0.25, 0), wc.darkened(0.35), false)
	# podea interioara
	_wbox(body, Vector3(W - 0.8, 0.1, D - 0.8), Vector3(0, 0.05, 0), floor_c, false)
	# etaje si rampe (la blocuri si pana pe acoperis)
	for k in range(1, floors + (1 if floors > 1 else 0)):
		var left := k % 2 == 1
		var L := 6.0
		var ox := -W / 2 + 0.4 + 1.6 if left else W / 2 - 0.4 - 1.6
		var z0 := -D / 2 + 0.4 if left else D / 2 - 0.4 - 0.0
		var z1 := z0 + L if left else z0 - L
		var lvl := H * k
		var zmin := minf(z0, z1)
		var zmax := maxf(z0, z1)
		var sx0 := ox - 1.6
		var sx1 := ox + 1.6
		var in0 := -W / 2 + 0.4
		var in1 := W / 2 - 0.4
		var zb0 := -D / 2 + 0.4
		var zb1 := D / 2 - 0.4
		var slab_c := floor_c if k < floors else Color("6b7280")
		_wbox(body, Vector3(sx0 - in0, 0.3, zb1 - zb0), Vector3((in0 + sx0) / 2, lvl, (zb0 + zb1) / 2), slab_c)
		_wbox(body, Vector3(in1 - sx1, 0.3, zb1 - zb0), Vector3((sx1 + in1) / 2, lvl, (zb0 + zb1) / 2), slab_c)
		if zmin > zb0 + 0.01:
			_wbox(body, Vector3(sx1 - sx0, 0.3, zmin - zb0), Vector3(ox, lvl, (zb0 + zmin) / 2), slab_c)
		if zmax < zb1 - 0.01:
			_wbox(body, Vector3(sx1 - sx0, 0.3, zb1 - zmax), Vector3(ox, lvl, (zmax + zb1) / 2), slab_c)
		var ang := atan2(H, L)
		var rlen := sqrt(L * L + H * H)
		var rb := StaticBody3D.new()
		rb.collision_layer = Game.L_WORLD
		body.add_child(rb)
		var rcs := CollisionShape3D.new()
		var rbs := BoxShape3D.new()
		rbs.size = Vector3(3.0, 0.3, rlen)
		rcs.shape = rbs
		rb.add_child(rcs)
		CharacterBuilder.box(rb, rbs.size, Color("a16207"), Vector3.ZERO)
		rb.position = Vector3(ox, lvl - H / 2 - 0.15, (z0 + z1) / 2)
		rb.rotation.x = -ang if left else ang
	# usa, copertina, trepte
	CharacterBuilder.box(body, Vector3(door_w + 0.4, 0.15, 0.5), Color("3f2a1d"), Vector3(0, 2.65, D / 2 + 0.05))
	CharacterBuilder.box(body, Vector3(door_w + 1.2, 0.12, 1.4), Color("b91c1c") if floors == 1 else Color("1e3a8a"), Vector3(0, 2.8, D / 2 + 0.7))
	CharacterBuilder.box(body, Vector3(door_w + 0.8, 0.18, 0.9), Color("9ca3af"), Vector3(0, 0.09, D / 2 + 0.45))
	# geamuri pe toate peretii + balcoane
	for f in floors:
		var wy: float = f * H + 1.7
		for x in [-4.0, 4.0]:
			_win(body, Vector3(1.6, 1.3, 0.1), Vector3(x, wy, D / 2 + 0.2))
		for x in [-3.5, 0.0, 3.5]:
			_win(body, Vector3(1.6, 1.3, 0.1), Vector3(x, wy, -D / 2 - 0.2))
		for z in [-2.5, 2.5]:
			_win(body, Vector3(0.1, 1.3, 1.6), Vector3(W / 2 + 0.2, wy, z))
			_win(body, Vector3(0.1, 1.3, 1.6), Vector3(-W / 2 - 0.2, wy, z))
		if f > 0:
			CharacterBuilder.box(body, Vector3(2.4, 0.15, 1.1), Color("94a3b8"), Vector3(4.0, f * H + 0.9, D / 2 + 0.55))
			CharacterBuilder.box(body, Vector3(2.4, 0.7, 0.05), Color("475569"), Vector3(4.0, f * H + 1.3, D / 2 + 1.05))
		if f < 2:
			var lt := OmniLight3D.new()
			lt.position = Vector3(0, f * H + 2.6, 0)
			lt.omni_range = 9.0
			lt.light_energy = 1.1
			lt.shadow_enabled = false
			body.add_child(lt)
		if store_kind != "" and f == 0:
			Places.furnish_store(self, body, store_kind)
		elif store_kind == "":
			_furnish(body, f, H)
	if floors > 1:
		# detalii pe acoperis: aer conditionat, rezervor
		CharacterBuilder.box(body, Vector3(1.4, 0.9, 1.2), Color("cbd5e1"), Vector3(-2.0, total + 0.6, -3.0))
		CharacterBuilder.cyl(body, 0.9, 1.6, Color("78716c"), Vector3(3.0, total + 1.0, -3.0))
		var sign := Label3D.new()
		sign.text = tx("BLOC", "APARTMENTS")
		sign.font_size = 90
		sign.pixel_size = 0.01
		sign.outline_size = 14
		sign.position = Vector3(0, 3.2 * 1.0 + 0.3 + 2.0, D / 2 + 0.35)
		body.add_child(sign)
	if prop_parent == self or prop_parent == null:
		rects.append(Rect2(center - Vector2(W, D) / 2.0 - Vector2(0.5, 0.5), Vector2(W, D) + Vector2(1, 1)))

func _build_shop() -> void:
	var v := Node3D.new()
	var B := CharacterBuilder
	B.box(v, Vector3(7, 3.6, 5), Color("f1f5f9"), Vector3(0, 1.8, 0))
	B.box(v, Vector3(7.4, 0.5, 5.4), Color("dc2626"), Vector3(0, 3.8, 0))
	B.box(v, Vector3(2.2, 2.4, 0.2), Color("0ea5e9"), Vector3(0, 1.2, 2.55))
	B.box(v, Vector3(2.0, 1.0, 0.2), Color("fde047"), Vector3(-2.2, 2.0, 2.55), Vector3.ZERO, true)
	var l := Label3D.new()
	l.text = tx("MAGAZIN", "SHOP")
	l.font_size = 120
	l.pixel_size = 0.012
	l.outline_size = 20
	l.position = Vector3(0, 5.2, 2.7)
	v.add_child(l)
	_add_prop(v, Vector2(shop_pos.x, shop_pos.z), Vector2(3.5, 2.5), 4.0)

# ---------- creaturi ----------
func _spawn_creatures() -> void:
	var counts: Dictionary = {
		"island": {"fish": 22, "shark": 3, "dolphin": 3, "manta": 2, "whale": 1, "boar": 5, "rabbit": 5},
		"wild": {"fish": 12, "dolphin": 2, "deer": 6, "boar": 5, "rabbit": 6},
		"town": {"fish": 6, "dolphin": 1, "boar": 2, "rabbit": 5},
	}[world_id]
	for k in counts:
		for i in counts[k]:
			var c := Creature.new()
			c.kind = k
			c.arena = self
			add_child(c)
			if k in ["fish", "shark", "dolphin", "manta", "whale"]:
				c.global_position = random_water_point()
			else:
				var p := random_land_point_near(Vector3(rng.randf_range(-30, 30), 0, rng.randf_range(-30, 30)), 25.0)
				if p == Vector3(0, 0, 0) or not on_land(p, 2.0):
					p = shop_pos + Vector3(rng.randf_range(-15, 15), 0.2, rng.randf_range(12, 25))
				c.global_position = p

func spawn_pickup(kind: String, qty: int, pos: Vector3) -> void:
	var n := Node3D.new()
	n.set_meta("kind", kind)
	n.set_meta("qty", qty)
	n.set_meta("ttl", 120.0)
	var col: String = {"meat": "ef4444", "fish": "60a5fa", "shark_meat": "f43f5e", "space_rock": "c084fc", "dino_meat": "84cc16", "dragon_meat": "ea580c", "brick": "b45309", "glass": "a5f3fc", "metal": "94a3b8"}.get(kind, "fbbf24")
	CharacterBuilder.box(n, Vector3(0.45, 0.3, 0.6), Color(col), Vector3(0, 0.2, 0), Vector3.ZERO, true)
	var lb := Label3D.new()
	lb.text = "%s x%d" % [item_name(kind), qty]
	lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	lb.pixel_size = 0.005
	lb.font_size = 40
	lb.outline_size = 10
	lb.position.y = 0.9
	n.add_child(lb)
	add_child(n)
	n.global_position = pos
	pickups.append(n)

# ---------- interfata ----------
func _lbl(size: int, col := Color.WHITE) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	l.add_theme_constant_override("outline_size", 6)
	return l

func _build_ui() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 6
	layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(layer)
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = Game.theme_res
	layer.add_child(root)
	water_overlay = ColorRect.new()
	water_overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	water_overlay.color = Color(0.05, 0.3, 0.6, 0.4)
	water_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	water_overlay.visible = false
	root.add_child(water_overlay)
	sv_label = _lbl(22)
	sv_label.position = Vector2(20, 120)
	root.add_child(sv_label)
	inv_label = _lbl(18, Color("e2e8f0"))
	inv_label.position = Vector2(20, 220)
	root.add_child(inv_label)
	sv_label.visible = false
	inv_label.visible = false
	_build_panel(root)
	loc_label = _lbl(20, Color("fef08a"))
	loc_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	loc_label.position = Vector2(-640, 14)
	loc_label.custom_minimum_size = Vector2(620, 0)
	loc_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	root.add_child(loc_label)
	mode_label = _lbl(22, Color("fbbf24"))
	mode_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	mode_label.position = Vector2(-300, 140)
	mode_label.custom_minimum_size = Vector2(600, 0)
	mode_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	root.add_child(mode_label)
	tip_label = _lbl(16, Color("86efac"))
	tip_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	tip_label.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	tip_label.position = Vector2(-380, 78)
	tip_label.custom_minimum_size = Vector2(360, 0)
	tip_label.size = Vector2(360, 10)
	tip_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tip_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	var tsb := StyleBoxFlat.new()
	tsb.bg_color = Color(0.04, 0.08, 0.12, 0.55)
	tsb.set_corner_radius_all(8)
	tsb.content_margin_left = 10
	tsb.content_margin_right = 10
	tsb.content_margin_top = 4
	tsb.content_margin_bottom = 4
	tip_label.add_theme_stylebox_override("normal", tsb)
	root.add_child(tip_label)
	shop_panel = PanelContainer.new()
	shop_panel.set_anchors_preset(Control.PRESET_CENTER)
	shop_panel.position = Vector2(-280, -240)
	shop_panel.custom_minimum_size = Vector2(620, 0)
	shop_panel.position = Vector2(-310, -290)
	shop_panel.visible = false
	var shop_sc := ScrollContainer.new()
	shop_sc.custom_minimum_size = Vector2(600, 560)
	shop_panel.add_child(shop_sc)
	shop_box = VBoxContainer.new()
	shop_box.add_theme_constant_override("separation", 6)
	shop_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	shop_sc.add_child(shop_box)
	root.add_child(shop_panel)

func _refresh_shop() -> void:
	for ch in shop_box.get_children():
		ch.queue_free()
	var t := _lbl(30, Color("fbbf24"))
	var title := tx("Magazin", "Shop")
	if shop_mode != "":
		title = String(Places.KINDS[shop_mode].name).capitalize()
	t.text = "%s  —  %d %s" % [title, coins, tx("monede", "coins")]
	shop_box.add_child(t)
	var groups: Array = SHOP_GROUPS
	match shop_mode:
		"lidl":
			groups = [SHOP_GROUPS[0]]
		"kaufland":
			groups = [SHOP_GROUPS[0], SHOP_GROUPS[3]]
		"dedeman":
			groups = [SHOP_GROUPS[1]]
		"petshop":
			groups = PET_GROUPS
	for grp in groups:
		var gl := _lbl(20, Color("93c5fd"))
		gl.text = tx(grp[0], grp[1])
		shop_box.add_child(gl)
		var gg := GridContainer.new()
		gg.columns = 2
		gg.add_theme_constant_override("h_separation", 6)
		gg.add_theme_constant_override("v_separation", 6)
		for it in grp[2]:
			var k: String = it[0]
			var qty: int = it[1]
			var price: int = it[2]
			var b := Button.new()
			var nm := item_name(k) + (" x%d" % qty if qty > 1 else "")
			b.text = "%s  (%d)" % [nm, price]
			b.custom_minimum_size = Vector2(290, 0)
			var gear: bool = k in ["armor", "boots", "dmg1", "dmg2"]
			b.disabled = coins < price or (gear and owned.get(k, false))
			b.pressed.connect(func():
				coins -= price
				if k == "medkit":
					player.hp = player.max_hp
				elif k == "armor":
					owned[k] = true
					player.max_hp = 150.0
					player.hp = 150.0
				elif k == "boots":
					owned[k] = true
					player.base_speed = 8.0
				elif k == "pet":
					_adopt_pet()
				elif k.begins_with("pet_"):
					var pk := k.substr(4)
					if pk in ["lion", "tiger", "elephant", "giraffe", "wolf"]:
						if inv["cage"] > 0:
							inv["cage"] -= 1
							place_cage(pk)
						else:
							coins += price
							say(tx("Ai nevoie de o cușcă (o cumperi de aici, la Accesorii) pentru animalele sălbatice!", "You need a cage (buy one under Accessories) for wild animals!"))
					else:
						_adopt_pet(pk)
				elif k == "dmg1" or k == "dmg2":
					owned[k] = true
					player.dmg_mult = 1.6 if owned.get("dmg2", false) else 1.25
				else:
					inv[k] += qty
				Game.play_ui("pickup")
				_refresh_shop())
			gg.add_child(b)
		shop_box.add_child(gg)
	var sell := _lbl(20)
	sell.text = tx("Vinzi (tot):", "Sell (all):")
	shop_box.add_child(sell)
	for k in SELL_PRICES:
		if inv.get(k, 0) > 0 and not (k in ["wood", "stone", "brick", "glass", "concrete", "asphalt"] and inv[k] < 5):
			var b2 := Button.new()
			b2.text = "%s x%d  →  +%d" % [item_name(k), inv[k], inv[k] * SELL_PRICES[k]]
			b2.pressed.connect(func():
				coins += inv[k] * SELL_PRICES[k]
				stat("sold", inv[k] * SELL_PRICES[k])
				inv[k] = 0
				Game.play_ui("good")
				_refresh_shop())
			shop_box.add_child(b2)
	var ml := _lbl(20)
	ml.text = tx("Misiuni:", "Missions:")
	shop_box.add_child(ml)
	if active_mission != "":
		var am := get_mission(active_mission)
		var al := _lbl(18, Color("86efac"))
		al.text = "%s: %s (%d/%d)  +%d" % [Game.pick(am.name), Game.pick(am.desc), int(mission_progress()), am.qty, am.reward]
		shop_box.add_child(al)
	else:
		for m in MISSIONS:
			if m.id in done_missions or (m.has("world") and m.world != world_id):
				continue
			var mb := Button.new()
			mb.text = "%s — %s  (+%d)" % [Game.pick(m.name), Game.pick(m.desc), m.reward]
			mb.pressed.connect(func():
				active_mission = m.id
				mission_base = stats.get(m.stat, 0)
				_refresh_shop())
			shop_box.add_child(mb)
	var cl := Button.new()
	cl.text = tx("Închide", "Close")
	cl.pressed.connect(close_shop)
	shop_box.add_child(cl)

func _store_interact(st: Dictionary) -> void:
	if st.kind == "gym":
		if Time.get_ticks_msec() / 1000.0 - _gym_t < 0.9:
			return
		if thirst < 12.0 or hunger < 12.0:
			say(tx("Ești prea obosit și flămând pentru sport. Mănâncă și bea!", "Too tired and hungry to work out. Eat and drink!"))
			return
		_gym_t = Time.get_ticks_msec() / 1000.0
		gym_reps += 1
		thirst = maxf(0.0, thirst - 2.5)
		hunger = maxf(0.0, hunger - 1.5)
		stat("gym")
		Game.play_ui("pickup")
		if gym_reps % 10 == 0:
			player.max_hp = minf(player.max_hp + 10.0, 250.0)
			player.hp = player.max_hp
			say(tx("Ai devenit mai puternic! Viață maximă: %d" % int(player.max_hp), "You got stronger! Max health: %d" % int(player.max_hp)))
		else:
			say(tx("Repetarea %d. Continuă!" % gym_reps, "Rep %d. Keep going!" % gym_reps))
		return
	open_shop(st.kind)

func place_cage(pet_kind := "") -> void:
	var fwd := -player.global_basis.z
	fwd.y = 0.0
	fwd = fwd.normalized()
	var pos := player.global_position + fwd * 4.5
	var q := PhysicsRayQueryParameters3D.create(pos + Vector3(0, 6, 0), pos + Vector3(0, -12, 0), Game.L_WORLD)
	var r := get_world_3d().direct_space_state.intersect_ray(q)
	if not r.is_empty():
		pos = r.position
	var cage := Places.make_cage(self, pos, atan2(-fwd.x, -fwd.z), pet_kind)
	if pet_kind == "":
		# animalul tau din apropiere intra in cusca
		var best: Pet = null
		var bd := 9.0
		for pt in pets:
			if is_instance_valid(pt) and not pt.stay and pt.global_position.distance_to(pos) < bd:
				bd = pt.global_position.distance_to(pos)
				best = pt
		if best != null:
			pets.erase(best)
			best.stay = true
			best.roam = 0.9
			best.global_position = pos + Vector3(0, 0.1, 0)
			best.home = best.global_position
			cage.set_meta("pet", best)
			say(tx("Animalul tău e în cușcă. Ia-l înapoi cu J lângă cușcă.", "Your pet is in the cage."))
		else:
			say(tx("Cușca e pusă. Ai o plasă? Prinde animale sălbatice cu K.", "Cage placed."))
	Game.play_ui("pickup")

func _capture_or_cage() -> void:
	if inv.get("cage", 0) <= 0:
		return
	if inv.get("net", 0) > 0:
		var best: Creature = null
		var bd := 9.0
		for c in get_tree().get_nodes_in_group("creature"):
			if c is Creature and c.alive and c.kind in ["deer", "boar", "rabbit"]:
				var d: float = c.global_position.distance_to(player.global_position)
				if d < bd:
					bd = d
					best = c
		if best != null:
			var map := {"deer": "deer", "boar": "hog", "rabbit": "fox"}
			var pk: String = map[best.kind]
			best.queue_free()
			inv["net"] -= 1
			inv["cage"] -= 1
			place_cage(pk)
			stat("capture")
			say(tx("Ai prins animalul! E în cușcă.", "You caught the animal! It is in the cage."))
			return
	inv["cage"] -= 1
	place_cage("")

func _toggle_pets_stay() -> void:
	var any_follow := false
	for pt in pets:
		if is_instance_valid(pt) and not pt.stay:
			any_follow = true
	for pt in pets:
		if not is_instance_valid(pt):
			continue
		if any_follow:
			pt.stay = true
			pt.roam = 4.0
			pt.home = pt.global_position
		else:
			pt.stay = false
	say(tx("Animalele rămân aici (în curtea ta)", "Pets stay here") if any_follow else tx("Animalele vin după tine", "Pets follow you"))

func open_shop(mode := "") -> void:
	shop_mode = mode
	shop_open = true
	_refresh_shop()
	shop_panel.visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func close_shop() -> void:
	shop_open = false
	shop_panel.visible = false
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

# ---------- actiuni ----------
func say(s: String) -> void:
	hud.show_center(s, 3.0)

func eat() -> void:
	for k in [["pizza", 55.0], ["bread", 40.0], ["meat", 25.0], ["shark_meat", 35.0], ["fish", 15.0]]:
		if inv[k[0]] > 0:
			inv[k[0]] -= 1
			hunger = minf(100.0, hunger + k[1])
			Game.play_ui("pickup")
			say(tx("Ai mâncat: ", "You ate: ") + item_name(k[0]))
			return
	say(tx("N-ai de mâncare. Vânează sau cumpără!", "No food. Hunt or buy some!"))

func drink() -> void:
	if inv.bottle > 0:
		inv.bottle -= 1
		thirst = minf(100.0, thirst + 45.0)
		Game.play_ui("pickup")
		say(tx("Ai băut apă.", "You drank water."))
	elif player.in_water and world_id != "island":
		thirst = minf(100.0, thirst + 40.0)
		say(tx("Ai băut din lac.", "You drank from the lake."))
	elif player.in_water:
		say(tx("Apa de mare nu se bea!", "You can't drink sea water!"))
	else:
		say(tx("N-ai apă. Cumpără o sticlă sau găsește un lac.", "No water. Buy a bottle or find a lake."))

func energy_visit(i: int) -> void:
	hud.show_center("ℹ " + Game.pick(Zones.ENERGY_INFO[i]), 8.0)
	if not energy_seen.has(i):
		energy_seen[i] = true
		stat("energy_info")
		Game.play_ui("good")

func on_world_hit(collider: Object, shooter: Fighter, w: Dictionary) -> void:
	if shooter == player and collider is Node3D and collider.has_meta("target") and collider.get_meta("target"):
		var tg: Node3D = collider
		tg.set_meta("target", false)
		stat("target")
		coins += 1
		Game.play_ui("good")
		var tw := tg.create_tween()
		tw.tween_property(tg, "rotation:x", -PI / 2, 0.15)
		tw.tween_interval(2.5)
		tw.tween_property(tg, "rotation:x", 0.0, 0.3)
		tw.tween_callback(func(): tg.set_meta("target", true))
		return
	if collider is Node3D and collider.has_meta("barrel"):
		var h: Node3D = collider.get_meta("barrel")
		if is_instance_valid(h) and h.visible:
			var bp := h.global_position + Vector3(0, 0.8, 0)
			h.visible = false
			(collider as StaticBody3D).collision_layer = 0
			_explode(bp, 6.0, 45.0, shooter)
			get_tree().create_timer(25.0).timeout.connect(func():
				if is_instance_valid(h):
					h.visible = true
					(collider as StaticBody3D).collision_layer = Game.L_WORLD)
		return
	if shooter != player or w.kind != "melee":
		return
	if collider.has_meta("harvest"):
		var h: Dictionary = collider.get_meta("harvest")
		h.hp -= 1
		Game.play_sfx("hit", self, collider.global_position)
		if collider.has_meta("crop_vis"):
			var cv: Node3D = collider.get_meta("crop_vis")
			var ck: String = h.kind
			inv[ck] = inv.get(ck, 0) + 1
			stat("harvest")
			cv.visible = false
			(collider as StaticBody3D).collision_layer = 0
			hud.show_center("+1 %s  ·  %s" % [item_name(ck), Game.pick(Zones.CROP_FACTS[ck])], 4.0)
			get_tree().create_timer(60.0).timeout.connect(func():
				if is_instance_valid(cv):
					cv.visible = true
					(collider as StaticBody3D).collision_layer = Game.L_WORLD)
			return
		if h.hp <= 0:
			inv[h.kind] += h.qty
			if h.kind == "wood":
				stat("wood", h.qty)
			say("+%d %s" % [h.qty, item_name(h.kind)])
			collider.queue_free()
	elif collider.has_meta("block"):
		var t: String = collider.get_meta("block")
		inv[t] += 1
		blocks.erase(Vector3i((collider.global_position / 2.0).floor()))
		collider.queue_free()

var build_prefab := 0  # 0 bloc, 1 casa, 2 drum

func _try_place() -> void:
	var need := 1 if build_prefab == 0 else (38 if build_prefab == 1 else (6 if build_prefab == 2 else 5))
	if inv[block_type] < need:
		say(tx("N-ai destule materiale (trebuie %d). Taie copaci, sparge pietre (F) sau cumpără de la magazin." % need, "Not enough material (need %d). Chop trees, mine rocks (F) or buy at the shop." % need))
		return
	var cam := player.cam
	var d := -cam.global_basis.z
	var q := PhysicsRayQueryParameters3D.create(cam.global_position + d * 2.0, cam.global_position + d * 11.0, Game.L_WORLD, [player.get_rid()])
	var r := get_world_3d().direct_space_state.intersect_ray(q)
	if r.is_empty():
		return
	var p: Vector3 = r.position + r.normal * 1.0
	var cell := Vector3i((p / 2.0).floor())
	if build_prefab == 0:
		_put_block(cell, block_type, true, creative)
		return
	var fx := Vector3i(1, 0, 0)
	var fz := Vector3i(0, 0, 1)
	if absf(d.x) > absf(d.z):
		fx = Vector3i(int(signf(d.x)), 0, 0)
		fz = Vector3i(0, 0, 1)
	else:
		fx = Vector3i(0, 0, int(signf(d.z)))
		fz = Vector3i(1, 0, 0)
	var n := 0
	if build_prefab == 2 or build_prefab == 3:
		for i in 6:
			if build_prefab == 3 and i == 2:
				continue
			if _put_block(cell + fx * i, block_type, false, creative):
				n += 1
	else:
		for i in 4:
			for j in 4:
				var edge := i == 0 or j == 0 or i == 3 or j == 3
				var door := i == 0 and (j == 1 or j == 2)
				for h in 3:
					var c2 := cell + fx * i + fz * j + Vector3i(0, h, 0)
					if h < 2 and edge and not (door):
						var t := "glass" if (h == 1 and (j == 1 or j == 2) and i == 3 and inv["glass"] > 0 and not creative) else block_type
						if _put_block(c2, t, false, creative):
							n += 1
					elif h == 2:
						if _put_block(c2, block_type, false, creative):
							n += 1
	if n > 0:
		Game.play_ui("pickup")

func _put_block(cell: Vector3i, btype: String, check_player: bool, free := false) -> bool:
	if (not free and inv.get(btype, 0) <= 0) or blocks.has(cell):
		return false
	var c := (Vector3(cell) + Vector3(0.5, 0.5, 0.5)) * 2.0
	var pp := player.global_position
	if check_player and absf(c.x - pp.x) < 1.5 and absf(c.z - pp.z) < 1.5 and c.y - 1.0 < pp.y + 1.8 and c.y + 1.0 > pp.y:
		return false
	var body := StaticBody3D.new()
	body.collision_layer = Game.L_WORLD
	var cs := CollisionShape3D.new()
	var bs := BoxShape3D.new()
	bs.size = Vector3(2, 2, 2)
	cs.shape = bs
	body.add_child(cs)
	var col: Color = LEGO_COLORS[btype] if LEGO_COLORS.has(btype) else BLOCKS[btype]
	var bmi := CharacterBuilder.box(body, Vector3(2, 2, 2), col, Vector3.ZERO)
	if btype == "glass":
		var gm := StandardMaterial3D.new()
		gm.albedo_color = Color(0.6, 0.85, 1.0, 0.35)
		gm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		gm.roughness = 0.1
		bmi.material_override = gm
	elif btype == "metal":
		var mm2 := StandardMaterial3D.new()
		mm2.albedo_color = col
		mm2.metallic = 0.8
		mm2.roughness = 0.35
		bmi.material_override = mm2
	CharacterBuilder.box(body, Vector3(2.02, 0.1, 2.02), col.darkened(0.25), Vector3(0, 0.5, 0))
	CharacterBuilder.box(body, Vector3(2.02, 0.1, 2.02), col.darkened(0.25), Vector3(0, -0.5, 0))
	body.set_meta("block", btype)
	add_child(body)
	body.global_position = c
	blocks[cell] = body
	if not free:
		inv[btype] -= 1
		stat("blocks")
	Game.play_sfx("hit", self, c)
	return true

func answer_quiz(i: int) -> void:
	var was := quiz_open
	super.answer_quiz(i)
	if was and i == quiz_correct:
		coins += 10
		stat("quiz")
		if in_school(player.global_position):
			stat("lesson")

func respawn(f: Fighter) -> void:
	if f == player:
		coins = coins / 2
		hunger = maxf(hunger, 60.0)
		thirst = maxf(thirst, 60.0)
		oxygen = 25.0
	super.respawn(f)

func _unhandled_input(e: InputEvent) -> void:
	super._unhandled_input(e)
	if e is InputEventKey and e.pressed and not shop_open and player != null and player.alive and player.driving:
		var dk := 0
		if e.physical_keycode in [KEY_MINUS, KEY_KP_SUBTRACT]:
			dk = -1
		elif e.physical_keycode in [KEY_EQUAL, KEY_KP_ADD, KEY_PLUS]:
			dk = 1
		if dk != 0:
			Game.speed_mult = clampf(snappedf(Game.speed_mult + dk * 0.1, 0.1), 0.2, 2.0)
			Game.save()
			hud.show_center(tx("Viteză vehicule: %d%%  (- mai încet / + mai tare)", "Vehicle speed: %d%%  (- slower / + faster)") % int(round(Game.speed_mult * 100.0)), 2.0)
	if e is InputEventKey and e.pressed and not e.echo and not shop_open and player != null and player.alive and not player.driving:
		if e.physical_keycode == KEY_K:
			_capture_or_cage()
		elif e.physical_keycode == KEY_J:
			_toggle_pets_stay()
	if build_mode and e is InputEventKey and e.pressed and not e.echo:
		var bi: int = e.physical_keycode - KEY_1
		if e.physical_keycode == KEY_L:
			creative = not creative
			block_type = LEGO_ORDER[0] if creative else "wood"
			say(tx("PARC LEGO: blocuri nelimitate, colorate (1-7 culoarea). L = înapoi la materiale", "LEGO PARK: unlimited colored blocks (1-7 color). L = back to materials") if creative else tx("Înapoi la materiale", "Back to materials"))
		var ord: Array = LEGO_ORDER if creative else BLOCK_ORDER
		if bi >= 0 and bi < ord.size():
			block_type = ord[bi]
		if e.physical_keycode == KEY_H:
			build_prefab = (build_prefab + 1) % 4
			say([tx("Mod: bloc câte unul", "Mode: single block"), tx("Mod: CASĂ întreagă (38 blocuri)", "Mode: whole HOUSE (38 blocks)"), tx("Mod: DRUM (6 blocuri)", "Mode: ROAD (6 blocks)"), tx("Mod: GARD cu poartă (5 blocuri)", "Mode: FENCE with gate (5 blocks)")][build_prefab])

func _spawn_vehicles() -> void:
	var list := ["car", "moto", "taxi", "moto", "tank", "heli", "truck", "bus", "race", "bike", "scooter", "carriage", "police", "tractor", "ambulance", "firetruck"]
	var cols := ["ef4444", "3b82f6", "facc15", "22c55e", "f97316", "a855f7"]
	var spots: Array = []
	for row in 3:
		for i in 12:
			var p := shop_pos + Vector3(-30.0 + i * 8.0, 0.3, 16.0 + row * 12.0)
			if on_land(p, 6.0) and p.distance_to(shop_pos) > 10.0:
				spots.append(p)
	var n := 0
	for k in list:
		if n >= spots.size():
			break
		var v: Car
		if k == "tank":
			v = Tank.new()
		elif k == "heli":
			v = Heli.new()
		else:
			v = Car.new()
			v.kind = k
			v.body_color = Color(cols[n % cols.size()])
		v.arena = self
		add_child(v)
		v.global_position = spots[n]
		v.rotation.y = PI
		cars.append(v)
		n += 1

func _chunk_of(p: Vector3) -> Vector2i:
	return Vector2i(int(floor((p.x + 70.0) / 140.0)), int(floor((p.z + 70.0) / 140.0)))

var light_chunks := {}

func _update_chunks(delta: float) -> void:
	chunk_t -= delta
	var high := player.global_position.y > 25.0
	if chunk_t <= 0.0:
		chunk_t = 0.25 if high else 0.4
		var pc := _chunk_of(player.global_position)
		var rad := 3 if high else 1
		if high and player.driving and player.car != null:
			var ahead: Vector3 = player.car.global_position - player.car.global_basis.z * 220.0
			pc = _chunk_of(ahead)
			rad = 2
		for dx in range(-rad, rad + 1):
			for dz in range(-rad, rad + 1):
				var k := Vector2i(pc.x + dx, pc.y + dz)
				if k != Vector2i(0, 0) and not chunks.has(k) and not (k in chunk_queue):
					chunk_queue.append(k)
		if not high:
			var pc2 := _chunk_of(player.global_position)
			for k in light_chunks.keys():
				if maxi(absi(k.x - pc2.x), absi(k.y - pc2.y)) <= 1 and chunks.has(k):
					chunks[k].queue_free()
					chunks.erase(k)
					light_chunks.erase(k)
					chunk_queue.append(k)
		var pcu := _chunk_of(player.global_position)
		for k in chunks.keys():
			if k != AIRPORT and maxi(absi(k.x - pcu.x), absi(k.y - pcu.y)) > (5 if high else 2):
				chunks[k].queue_free()
				chunks.erase(k)
				light_chunks.erase(k)
		chunk_queue = chunk_queue.filter(func(k): return maxi(absi(k.x - pcu.x), absi(k.y - pcu.y)) <= (6 if high else 1))
	if not chunk_queue.is_empty():
		var nk: Vector2i = chunk_queue.pop_front()
		if not chunks.has(nk):
			_gen_chunk(nk.x, nk.y, high)
	var sp := player.global_position
	seabed.global_position = Vector3(snappedf(sp.x, 50.0), -5.5, snappedf(sp.z, 50.0))
	water_mi.global_position = Vector3(snappedf(sp.x, 20.0), WATER_Y, snappedf(sp.z, 20.0))

func _gen_chunk(cx: int, cz: int, light := false) -> void:
	var node := Node3D.new()
	add_child(node)
	chunks[Vector2i(cx, cz)] = node
	if Vector2i(cx, cz) == AIRPORT:
		_gen_airport(node)
		return
	if world_id == "island":
		return
	if Vector2i(cx, cz) == Places.DRAGON:
		Places.gen_dragon_forest(self, node)
		return
	if Zones.gen(self, node, Vector2i(cx, cz)):
		return
	var crng := RandomNumberGenerator.new()
	crng.seed = hash(Vector3i(cx, cz, world_id.hash()))
	var org := Vector2(cx * 140.0, cz * 140.0)
	prop_parent = node
	_slab(Rect2(org - Vector2(70, 70), Vector2(140, 140)), 0.0, 5.0, Color(theme.floor_a), true)
	if light:
		light_chunks[Vector2i(cx, cz)] = true
		prop_parent = self
		return
	if world_id == "town":
		CharacterBuilder.box(node, Vector3(7.0, 0.04, 140.0), Color("52525b"), Vector3(org.x, 0.03, org.y)).material_override = _wall_mat(Color("52525b"))
		CharacterBuilder.box(node, Vector3(140.0, 0.04, 7.0), Color("52525b"), Vector3(org.x, 0.03, org.y)).material_override = _wall_mat(Color("52525b"))
		CharacterBuilder.box(node, Vector3(0.3, 0.045, 140.0), Color("fde047"), Vector3(org.x, 0.05, org.y))
		CharacterBuilder.box(node, Vector3(140.0, 0.045, 0.3), Color("fde047"), Vector3(org.x, 0.05, org.y))
	if world_id == "town":
		_street_lamps(node, org)
		_street_props(node, org)
	var resi := false
	var fixed_stores: Array = []
	if world_id == "town":
		resi = (Vector2i(cx, cz) in [Vector2i(-1, 0), Vector2i(1, -1), Vector2i(-1, 1)]) or (not (cx == 0 and cz == 0) and crng.randf() < 0.3)
		if cx == 0 and cz == 0:
			fixed_stores = [[Vector2(27, -27), 0.0, "lidl"], [Vector2(-27, -27), 0.0, "kaufland"], [Vector2(27, 27), PI, "dedeman"], [Vector2(-45, 27), PI, "gym"], [Vector2(45, 27), PI, "petshop"]]
			for fs in fixed_stores:
				Places.build_store(self, org + fs[0], fs[1], fs[2])
		if resi:
			Places.gen_houses(self, node, org, crng)
	var kinds: Array = theme.props
	var step := 13.0 if world_id == "wild" else 18.0
	var x := -70.0 + 7.0
	while x < 70.0 - 5.0:
		var z := -70.0 + 7.0
		while z < 70.0 - 5.0:
			var lc := Vector2(x + crng.randf_range(-3, 3), z + crng.randf_range(-3, 3))
			var skip := world_id == "town" and (absf(lc.x) < 9.0 or absf(lc.y) < 9.0)
			if resi:
				skip = true
			for fs in fixed_stores:
				if lc.distance_to(fs[0]) < 14.0:
					skip = true
			if world_id == "town" and cx == 0 and cz == 0 and absf(x + 27.0) < 1.0 and absf(z - 27.0) < 1.0:
				_build_school(Vector2(-27.0, 27.0))
				skip = true
			if not skip and crng.randf() < 0.55:
				var c := org + lc
				var kind: String = kinds[crng.randi() % kinds.size()]
				if world_id == "town" and kind == "building":
					var yaw := 0.0
					if absf(lc.y) >= absf(lc.x):
						yaw = PI if lc.y > 0 else 0.0
					else:
						yaw = -PI / 2 if lc.x > 0 else PI / 2
					if crng.randf() < 0.14:
						var sk: Array = Places.KINDS.keys()
						Places.build_store(self, c, yaw, sk[crng.randi() % sk.size()])
					else:
						_build_enterable(c, (1 + crng.randi() % 3) if crng.randf() < 0.6 else (3 + crng.randi() % 4), yaw)
				else:
					if kind == "building" and world_id == "town":
						_kenney_building(node, Vector3(c.x, 0, c.y), crng)
					else:
						if kind == "building":
							kind = "crate"
						var saved := rng
						rng = crng
						var p := _make_prop(kind)
						rng = saved
						var body := _add_prop(p.v, c, p.half, p.h)
						if kind in ["tree", "pine"]:
							body.set_meta("harvest", {"kind": "wood", "hp": 4, "qty": 5})
						elif kind == "rock":
							body.set_meta("harvest", {"kind": "stone", "hp": 4, "qty": 4})
			z += step
		x += step
	prop_parent = self
	var spec: Dictionary = {"wild": {"deer": 3, "boar": 2, "rabbit": 3}, "town": {"rabbit": 3, "boar": 1}}[world_id]
	for k in spec:
		for i in spec[k]:
			var cr := Creature.new()
			cr.kind = k
			cr.arena = self
			node.add_child(cr)
			cr.global_position = Vector3(org.x + crng.randf_range(-60, 60), 0.3, org.y + crng.randf_range(-60, 60))

func _spawn_traffic() -> void:
	var cols := ["ef4444", "3b82f6", "facc15", "22c55e", "f97316", "a855f7", "e5e7eb"]
	var kinds := ["car", "taxi", "bus", "truck", "police", "moto", "delivery", "car"]
	for i in 8:
		var v := Car.new()
		v.kind = kinds[i % kinds.size()]
		v.body_color = Color(cols[i % cols.size()])
		v.arena = self
		v.ai = true
		v.ai_speed = rng.randf_range(14.0, 24.0)
		add_child(v)
		traffic.append(v)
		# doua benzi: pe axa x (z=-1.8 / +1.8) si pe axa z (x=±1.8)
		var along_x := i % 2 == 0
		var lane := 1.8 if (i / 2) % 2 == 0 else -1.8
		if along_x:
			v.global_position = Vector3(rng.randf_range(-60, 60), 0.3, lane)
			v.rotation.y = PI / 2 if lane > 0 else -PI / 2
		else:
			v.global_position = Vector3(lane, 0.3, rng.randf_range(-60, 20))
			v.rotation.y = 0.0 if lane > 0 else PI
		if v.marker:
			v.marker.queue_free()
			v.marker = null
	_spawn_circles()
	for i in 14:
		var wk := Walker.new()
		wk.arena = self
		add_child(wk)
		var on_x := i % 2 == 0
		var off := 5.5 if (i / 2) % 2 == 0 else -5.5
		wk.global_position = Vector3(rng.randf_range(-60, 60), 0.1, off) if on_x else Vector3(off, 0.1, rng.randf_range(-60, 20))
		wk.dir = Vector3(1, 0, 0) if on_x else Vector3(0, 0, 1)
		if rng.randf() < 0.5:
			wk.dir = -wk.dir

func _spawn_circles() -> void:
	for ci in 6:
		var cx := rng.randf_range(-55.0, 55.0)
		var cz := 8.0 if ci % 2 == 0 else -8.0
		var ctr := Vector3(cx, 0.1, cz)
		var n := 3 + rng.randi() % 2
		for k in n:
			var a := TAU * k / n
			var wk := Walker.new()
			wk.arena = self
			wk.talker = true
			wk.face_to = ctr
			add_child(wk)
			wk.global_position = ctr + Vector3(cos(a), 0, sin(a)) * 1.3

func force_exit_car() -> void:
	var p := player
	if not p.driving or p.car == null:
		return
	var c: Car = p.car
	p.driving = false
	p.car = null
	c.driver = null
	p.col.set_deferred("disabled", false)
	p.model.visible = true
	p.arm.spring_length = 0.0 if p.first_person else 3.6
	p.global_position = c.global_position + c.global_basis.x * (2.6 if not (c is Airplane or c is SpaceRocket) else 5.0) + Vector3(0, 0.6, 0)
	p.velocity = Vector3.ZERO

func _toggle_car() -> void:
	var p := player
	if p.driving:
		var c: Car = p.car
		var high: bool = c.global_position.y > 3.0
		force_exit_car()
		if high and p.alive:
			p.set_chute(true)
			say(tx("Parașuta s-a deschis! Ghidează-te cu W/A/S/D.", "Parachute open! Steer with W/A/S/D."))
	else:
		var best: Car = null
		var bd := 6.0
		for c in cars + traffic:
			if not is_instance_valid(c) or c.wrecked:
				continue
			var dd: float = c.global_position.distance_to(p.global_position)
			if c.driver == null and dd < bd:
				bd = dd
				best = c
		if best != null and p.alive:
			if best.ai:
				best.ai = false
				best.speed = 0.0
				stat("steal")
				say(tx("Ai furat o mașină!", "You stole a car!"))
			p.set_chute(false)
			p.driving = true
			p.car = best
			best.driver = p
			p.col.set_deferred("disabled", true)
			p.model.visible = best.rider
			p.arm.spring_length = best.cam_dist

func stat(k: String, n := 1) -> void:
	stats[k] = stats.get(k, 0) + n

func get_mission(id: String) -> Dictionary:
	for m in MISSIONS:
		if m.id == id:
			return m
	return {}

func mission_progress() -> float:
	var m := get_mission(active_mission)
	if m.is_empty():
		return 0.0
	return stats.get(m.stat, 0) - mission_base

func _check_mission() -> void:
	if active_mission == "":
		return
	var m := get_mission(active_mission)
	if mission_progress() >= m.qty:
		coins += m.reward
		done_missions.append(active_mission)
		hud.show_center(tx("Misiune îndeplinită: ", "Mission complete: ") + Game.pick(m.name) + "  +%d" % m.reward, 5.0)
		Game.play_ui("good")
		active_mission = ""

# ---------- ciclu zi / noapte ----------
const DAY_LEN := 360.0
var day_t := 0.12
var sky_root: Node3D
var star_root: Node3D
var moon_mi: MeshInstance3D
var cloud_root: Node3D
var moon_light: DirectionalLight3D
var base_amb := 0.5
var base_sun := 1.0
var sky_cols := {}

func _build_sky() -> void:
	base_amb = env_ref.ambient_light_energy
	env_ref.fog_density *= 0.5
	base_fog = env_ref.fog_density
	env_ref.tonemap_exposure = 0.8
	env_ref.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env_ref.adjustment_enabled = true
	env_ref.adjustment_contrast = 1.1
	env_ref.adjustment_saturation = 1.12
	base_sun = sun_light.light_energy
	sky_cols = {"top": Color(theme.sky_top), "hor": Color(theme.sky_hor), "ground": Color(theme.ground), "fog": Color(theme.fog)}
	sky_root = Node3D.new()
	add_child(sky_root)
	# stele
	star_root = Node3D.new()
	sky_root.add_child(star_root)
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	var qm := SphereMesh.new()
	qm.radius = 1.0
	qm.height = 2.0
	qm.radial_segments = 4
	qm.rings = 2
	mm.mesh = qm
	mm.instance_count = 420
	var rr := RandomNumberGenerator.new()
	rr.seed = 7
	for i in 420:
		var d := Vector3(rr.randf_range(-1, 1), rr.randf_range(-0.6, 1), rr.randf_range(-1, 1)).normalized() * 420.0
		var sc := rr.randf_range(1.0, 3.0)
		mm.set_instance_transform(i, Transform3D(Basis().scaled(Vector3.ONE * sc), d))
	var smi := MultiMeshInstance3D.new()
	smi.multimesh = mm
	var um := StandardMaterial3D.new()
	um.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	um.albedo_color = Color("fff7d6")
	um.disable_fog = true
	smi.material_override = um
	smi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	star_root.add_child(smi)
	# luna
	moon_mi = MeshInstance3D.new()
	var ms := SphereMesh.new()
	ms.radius = 16.0
	ms.height = 32.0
	ms.radial_segments = 20
	ms.rings = 10
	moon_mi.mesh = ms
	var mmat := StandardMaterial3D.new()
	mmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mmat.albedo_color = Color("f1f5f9")
	mmat.disable_fog = true
	moon_mi.material_override = mmat
	moon_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sky_root.add_child(moon_mi)
	moon_light = DirectionalLight3D.new()
	moon_light.light_color = Color("8fa8ff")
	moon_light.light_energy = 0.0
	moon_light.shadow_enabled = false
	add_child(moon_light)
	# nori
	cloud_root = Node3D.new()
	sky_root.add_child(cloud_root)
	var cm := StandardMaterial3D.new()
	cm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	cm.albedo_color = Color(1, 1, 1, 0.92)
	cm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cm.disable_fog = true
	cloud_mat = cm
	for i in 16:
		var c := Node3D.new()
		var cx := rr.randf_range(-320, 320)
		var cz := rr.randf_range(-320, 320)
		c.position = Vector3(cx, rr.randf_range(95, 130), cz)
		for j in 5:
			var mi := MeshInstance3D.new()
			var sm2 := SphereMesh.new()
			var r2 := rr.randf_range(14, 26)
			sm2.radius = r2
			sm2.height = r2 * 1.1
			sm2.radial_segments = 10
			sm2.rings = 5
			mi.mesh = sm2
			mi.material_override = cm
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			mi.position = Vector3(rr.randf_range(-30, 30), rr.randf_range(-2, 4), rr.randf_range(-14, 14))
			mi.scale = Vector3(1.6, 0.6, 1.1)
			c.add_child(mi)
		cloud_root.add_child(c)

var cloud_mat: StandardMaterial3D

func _update_sky(delta: float) -> void:
	if sky_root == null:
		return
	day_t = fposmod(day_t + delta / DAY_LEN, 1.0)
	var elev := sin(day_t * TAU)
	var day := clampf(elev * 2.2 + 0.35, 0.0, 1.0)
	var night := clampf(-elev * 2.5 - 0.1, 0.0, 1.0)
	var dusk := clampf(1.0 - absf(elev) * 3.5, 0.0, 1.0)
	var top: Color = Color("0b55dc").lerp(Color("0a1030"), 1.0 - day)
	var hor: Color = Color("7ec0f7").lerp(Color("141a3c"), 1.0 - day)
	hor = hor.lerp(Color("ff9a5c"), dusk * 0.7)
	top = top.lerp(Color("5a4a8a"), dusk * 0.3)
	var alt0 := player.global_position.y
	var sp0 := clampf((alt0 - 250.0) / 550.0, 0.0, 1.0)
	top = top.lerp(Color("000008"), sp0)
	hor = hor.lerp(Color("02030f"), sp0 * 0.9)
	env_ref.fog_density = base_fog * (1.0 - sp0)
	env_ref.fog_sky_affect = 1.0 - sp0
	env_ref.fog_enabled = sp0 < 0.9
	sky_mat.sky_top_color = top
	sky_mat.sky_horizon_color = hor
	sky_mat.ground_horizon_color = hor
	sky_mat.ground_bottom_color = sky_cols.ground.lerp(Color("05070f"), 1.0 - day).lerp(Color("000008"), sp0)
	sky_mat.ground_horizon_color = sky_mat.ground_horizon_color.lerp(Color("02030f"), sp0)
	env_ref.fog_light_color = Color("a9d4f5").lerp(Color("0d1128"), 1.0 - day).lerp(Color("ffb27a"), dusk * 0.5)
	env_ref.ambient_light_energy = lerpf(0.2, base_amb, day)
	env_ref.ambient_light_color = Color(0.9, 0.9, 0.92).lerp(Color(0.45, 0.5, 0.85), 1.0 - day)
	# soarele (apare in cer prin lumina directionala)
	sun_light.rotation_degrees = Vector3(-elev * 78.0, 60.0 * cos(day_t * TAU) + 35.0, 0)
	sun_light.light_energy = base_sun * day
	sun_light.light_color = Color(1, 0.95, 0.85).lerp(Color(1, 0.6, 0.35), dusk)
	sun_light.visible = day > 0.01
	moon_light.rotation_degrees = Vector3(elev * 60.0 - 20.0, 200.0, 0)
	moon_light.light_energy = 0.3 * night
	moon_light.visible = night > 0.01
	# stele + luna + nori urmaresc jucatorul
	sky_root.global_position = Vector3(player.global_position.x, 0, player.global_position.z)
	var alt := player.global_position.y
	var sp := clampf((alt - 250.0) / 550.0, 0.0, 1.0)
	star_root.visible = night > 0.05 or sp > 0.05
	cloud_root.visible = alt < 260.0
	star_root.rotation.y = day_t * TAU * 0.5
	star_root.position.y = alt if sp > 0.05 else 0.0
	moon_mi.visible = night > 0.05
	var mdir := Vector3(-0.4, clampf(-elev, 0.0, 1.0) + 0.05, 0.9).normalized()
	moon_mi.position = mdir * 380.0
	cloud_mat.albedo_color = Color(1, 1, 1, 0.92).lerp(Color(0.25, 0.28, 0.4, 0.8), 1.0 - day).lerp(Color(1, 0.7, 0.5, 0.9), dusk * 0.6)
	cloud_root.position.x = fposmod(cloud_root.position.x + delta * 2.0 + 330.0, 660.0) - 330.0 - sky_root.global_position.x * 0.0
	# ferestrele se aprind noaptea
	if win_mat != null:
		win_mat.emission_energy_multiplier = lerpf(1.6, 0.1, day)
	if glow_mat != null:
		glow_mat.albedo_color.a = (1.0 - day) * 0.3

var beacon: Node3D
var beacon_done := 0

func _update_beacon() -> void:
	if active_mission != "deliver":
		if beacon != null:
			beacon.queue_free()
			beacon = null
		return
	var p := player
	if beacon == null:
		var pos := Vector3.ZERO
		for i in 30:
			var ang := rng.randf() * TAU
			var dist := rng.randf_range(60.0, 110.0)
			var cand := p.global_position + Vector3(cos(ang), 0, sin(ang)) * dist
			if is_land_pos(cand):
				pos = cand
				break
		if pos == Vector3.ZERO:
			return
		beacon = Node3D.new()
		var col := CharacterBuilder.cyl(beacon, 1.6, 60.0, Color(1, 0.85, 0.2, 0.35), Vector3(0, 30, 0))
		var bm := StandardMaterial3D.new()
		bm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		bm.albedo_color = Color(1, 0.85, 0.2, 0.35)
		bm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		bm.disable_fog = true
		col.material_override = bm
		col.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var lb := Label3D.new()
		lb.text = tx("LIVRARE", "DELIVERY")
		lb.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		lb.no_depth_test = true
		lb.pixel_size = 0.02
		lb.font_size = 60
		lb.outline_size = 14
		lb.position.y = 6.0
		beacon.add_child(lb)
		add_child(beacon)
		beacon.global_position = Vector3(pos.x, 0, pos.z)
	if Vector2(p.global_position.x - beacon.global_position.x, p.global_position.z - beacon.global_position.z).length() < 4.5 and p.global_position.y < 6.0:
		stat("deliver")
		Game.play_ui("good")
		say(tx("Livrat! ", "Delivered! ") + str(int(mission_progress())) + "/3")
		beacon.queue_free()
		beacon = null

func _process(delta: float) -> void:
	super._process(delta)
	if ended or get_tree().paused:
		return
	_update_chunks(delta)
	_update_sky(delta)
	_update_beacon()
	_update_loc()
	_update_indoors()
	_update_counters(delta)
	_update_space(delta)
	_cars_t -= delta
	if _cars_t <= 0.0:
		_cars_t = 2.0
		cars = cars.filter(func(c): return is_instance_valid(c))
		traffic = traffic.filter(func(c): return is_instance_valid(c))
	if world_id == "town" and not player.driving and player.global_position.y > 8.0 and not stats.has("roof"):
		var near_bld := false
		for r in rects:
			if r.has_point(Vector2(player.global_position.x, player.global_position.z)):
				near_bld = true
		if near_bld:
			stat("roof")
			say(tx("Ce panoramă! Ești pe un acoperiș.", "What a view! You are on a rooftop."))
	var p := player
	# nevoi
	if p.alive:
		hunger = maxf(0.0, hunger - 0.2 * delta)
		thirst = maxf(0.0, thirst - 0.28 * delta)
		if hunger <= 0.0 or thirst <= 0.0:
			_dmg_acc += 2.0 * delta
			if _dmg_acc >= 2.0:
				_dmg_acc = 0.0
				p.take_damage(2.0, null)
		var head_under := p.global_position.y + 1.6 < WATER_Y and is_water_at(p.global_position + Vector3(0, 1.6, 0))
		if head_under:
			oxygen -= delta
			if oxygen <= 0.0:
				_dmg_acc += 8.0 * delta
				if _dmg_acc >= 2.0:
					_dmg_acc = 0.0
					p.take_damage(2.0, null)
		else:
			oxygen = minf(25.0, oxygen + delta * 10.0)
	water_overlay.visible = p.cam.global_position.y < WATER_Y and is_water_at(p.cam.global_position)
	if p.in_water:
		stat("swim", 0)
		stats["swim"] = stats.get("swim", 0.0) + Vector2(p.velocity.x, p.velocity.z).length() * delta
	_check_mission()
	# actiuni
	if Input.is_action_just_pressed("vehicle"):
		_toggle_car()
	if p.driving and not p.alive:
		_toggle_car()
	if Input.is_action_just_pressed("eat"):
		eat()
	if Input.is_action_just_pressed("drink"):
		drink()
	if Input.is_action_just_pressed("build"):
		build_mode = not build_mode
	near_shop = p.global_position.distance_to(shop_pos) < 8.0
	if Input.is_action_just_pressed("interact") and p.alive:
		if p.driving and p.car.global_position.distance_to(service_pos) < 11.0:
			repair_car()
		elif not p.driving and _nearest_bed() != null:
			sleep_now()
		elif not p.driving and not Places.store_at(self, p.global_position).is_empty():
			_store_interact(Places.store_at(self, p.global_position))
		elif near_shop and not p.driving:
			open_shop()
		elif in_school(p.global_position) and not p.driving and not quiz_open:
			open_quiz()
	if Input.is_action_just_pressed("spawnmenu") and not shop_open and p.alive and not quiz_open:
		open_spawn()
	if Input.is_action_just_pressed("map") and not shop_open and p.alive and not quiz_open:
		open_map()
	if build_mode and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("fire"):
		_try_place()
	# obiecte de pe jos
	for n in pickups.duplicate():
		if not is_instance_valid(n):
			pickups.erase(n)
			continue
		n.rotation.y += delta * 2.0
		n.set_meta("ttl", n.get_meta("ttl") - delta)
		if n.global_position.distance_to(p.global_position + Vector3(0, 0.8, 0)) < 2.0:
			var k: String = n.get_meta("kind")
			inv[k] += n.get_meta("qty")
			Game.play_ui("pickup")
			say("+%d %s" % [n.get_meta("qty"), item_name(k)])
			pickups.erase(n)
			n.queue_free()
		elif n.get_meta("ttl") <= 0.0:
			pickups.erase(n)
			n.queue_free()
	# text
	_update_panel()
	_update_time_label()
	mode_label.text = (tx("CONSTRUIEȘTI: ", "BUILDING: ") + item_name(block_type) + tx("  (1-7 material, H = bloc/casă/drum, L = parc Lego, click = pune, cuțit = sparge)", "  (1-7 material, H = block/house/road, L = Lego park, click = place, knife = break)") + ("  [∞]" if creative else "  [%d]" % inv[block_type])) if build_mode else ""
	var tips: Array = []
	if not p.driving and Places.store_at(self, p.global_position).is_empty() and _nearest_bed() == null:
		var nbld = null
		var nbd := 6.0
		for bn in get_tree().get_nodes_in_group("building"):
			var dd: float = bn.to_global(Vector3(0, 0, 6.0)).distance_to(p.global_position)
			if dd < nbd and p.global_position.y < 3.0:
				nbd = dd
				nbld = bn
		if nbld != null and (nbld as Node3D).to_local(p.global_position).z > 5.0:
			tips.append(tx("Ușa e deschisă: mergi înainte ca să intri", "The door is open: walk forward to enter"))
	if build_mode:
		tips.append(tx("Construiești: click = pune bloc, 1-7 material, H = casă/drum/gard", "Building: click = place block, 1-7 material, H = house/road/fence"))
		tips.append(tx("B: ieși din modul construcție", "B: leave build mode"))
	if not p.driving:
		var nb: Car = null
		var nd := 6.0
		for c in cars + traffic:
			if not is_instance_valid(c) or c.wrecked:
				continue
			var d2: float = c.global_position.distance_to(p.global_position)
			if c.driver == null and d2 < nd:
				nd = d2
				nb = c
		if nb != null:
			tips.append((tx("Y: fură ", "Y: steal the ") if nb.ai else tx("Y: urcă în ", "Y: get in the ")) + Game.pick(nb.vname))
	elif p.car.kind in ["bike", "scooter", "moto"] and not (p.car is Heli or p.car is Tank):
		tips.append(tx("%s: W/S, A/D, Spațiu frână, - / + viteză, Y coboară", "%s: W/S, A/D, Space brake, - / + speed, Y exit") % Game.pick(p.car.vname))
	elif p.car is Heli:
		tips.append(tx("Elicopter: Spațiu urcă, Ctrl coboară, W/S, A/D, Y coboară (la sol)", "Helicopter: Space up, Ctrl down, W/S, A/D, Y exit (on ground)"))
	elif p.car is Tank:
		tips.append(tx("Tanc: W/S, A/D, mouse țintește, click trage, Y coboară", "Tank: W/S, A/D, mouse aims, click fires, Y exit"))
	elif p.car is Airplane or p.car is SpaceRocket:
		pass
	else:
		tips.append(tx("Vehicul: W/S accelerează, A/D virezi, Spațiu frână, Y coboară", "Vehicle: W/S drive, A/D steer, Space brake, Y exit"))
	if p.driving:
		var cc: Car = p.car
		tips.append(tx("Stare vehicul: ", "Vehicle health: ") + "%d%%" % int(100.0 * cc.hp / cc.max_hp))
		if cc is Airplane:
			tips.append(tx("Avion: W/S motor, A/D virează, Spațiu nas sus, Ctrl nas jos (decolezi la viteză mare), Y coboară cu parașuta", "Airplane: W/S throttle, A/D turn, Space nose up, Ctrl nose down (take off at speed), Y bail out") + (tx(", click = rachetă", ", click = missile") if cc.fighter else ""))
		elif cc is SpaceRocket:
			tips.append(tx("Rachetă: Spațiu motor sus, Ctrl jos, W/S, A/D. Peste 600 m ești în spațiu!", "Rocket: Space thrust up, Ctrl down, W/S, A/D. Above 600 m you are in space!"))
		if cc.global_position.distance_to(service_pos) < 11.0 and cc.hp < cc.max_hp:
			tips.append(tx("T: repară vehiculul (%d monede)", "T: repair vehicle (%d coins)") % _repair_cost(cc))
	elif p.chute:
		tips.append(tx("Parașută: W/A/S/D te ghidezi", "Parachute: steer with W/A/S/D"))
	elif not p.is_on_floor() and not p.in_water and p.global_position.y > 4.0:
		tips.append(tx("P: deschide parașuta", "P: open parachute"))
	if world_id == "wild" and not p.driving and Vector2(p.global_position.x - mt_pos.x, p.global_position.z - mt_pos.z).length() < 30.0 and p.global_position.y > 12.0:
		tips.append(tx("Ești pe munte! P: parapantă", "You are on the mountain! P: paraglider"))
	if near_shop and not p.driving:
		tips.append(tx("T: deschide magazinul", "T: open the shop"))
	if not p.driving:
		var stt := Places.store_at(self, p.global_position)
		if not stt.is_empty():
			if stt.kind == "gym":
				tips.append(tx("T: fă sport (repetări: %d)", "T: work out (reps: %d)") % gym_reps)
			else:
				tips.append(tx("T: cumpără (", "T: shop (") + Places.KINDS[stt.kind].name + ")")
	if inv.get("cage", 0) > 0 and not p.driving:
		tips.append(tx("K: pune cușca (animalul tău din apropiere intră în ea; cu plasă prinzi animale sălbatice)", "K: place cage (a pet nearby goes in; with a net you catch wild animals)"))
	if not pets.is_empty():
		tips.append(tx("J: animalele rămân aici / vin după tine", "J: pets stay here / follow you"))
	if not p.driving and _nearest_bed() != null:
		if sin(day_t * TAU) < 0.0:
			tips.append(tx("T: dormi până dimineața (", "T: sleep until morning (") + _fmt_time((1.0 - day_t) * DAY_LEN) + tx(" rămase)", " left)"))
		else:
			tips.append(tx("Pat: poți dormi doar noaptea", "Bed: you can only sleep at night"))
	if hunger < 35.0:
		tips.append(tx("Ți-e foame! C: mănâncă", "You're hungry! C: eat") if (inv.meat + inv.fish + inv.shark_meat + inv.bread) > 0 else tx("Ți-e foame! Vânează (F cuțit / arme) sau cumpără mâncare", "You're hungry! Hunt (F knife / guns) or buy food"))
	if thirst < 35.0:
		tips.append(tx("Ți-e sete! X: bea", "You're thirsty! X: drink") if inv.bottle > 0 or (p.in_water and world_id != "island") else tx("Ți-e sete! Cumpără apă la magazin", "You're thirsty! Buy water at the shop"))
	if p.in_water:
		tips.append(tx("În apă: Spațiu = sus, Ctrl = jos", "In water: Space = up, Ctrl = down"))
	if oxygen < 10.0:
		tips.append(tx("Aer puțin! Urcă la suprafață (Spațiu)", "Low air! Swim up (Space)"))
	if p.weapon().kind != "melee":
		var q := PhysicsRayQueryParameters3D.create(p.cam.global_position + (-p.cam.global_basis.z) * 2.2, p.cam.global_position + (-p.cam.global_basis.z) * 5.5, Game.L_WORLD, [p.get_rid()])
		var rr := get_world_3d().direct_space_state.intersect_ray(q)
		if not rr.is_empty() and rr.collider.has_meta("harvest"):
			tips.append(tx("F: ia cuțitul, apoi click ca să tai / spargi", "F: take the knife, then click to chop / mine"))
	if not build_mode and (inv.wood + inv.stone) >= 4:
		tips.append(tx("B: construiește cu lemnul și piatra", "B: build with your wood and stone"))
	tip_label.text = "\n".join(tips)
	tip_label.visible = not tips.is_empty()

var near_shop := false
