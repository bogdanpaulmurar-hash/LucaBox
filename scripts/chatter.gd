class_name Chatter
extends RefCounted
# Replici potrivite pentru 10 ani, vorbite cu vocile Windows (TTS).

const RO := [
	"Bună ziua! Ce vreme frumoasă avem astăzi.",
	"Știai că Pământul se învârte în jurul Soarelui într-un an?",
	"Mă duc la piață să cumpăr mere și pâine proaspătă.",
	"Luna este cel mai apropiat corp ceresc de Pământ.",
	"Ai învățat azi ceva nou? Eu am citit despre dinozauri.",
	"București este capitala României, un oraș foarte mare.",
	"Apa îngheață la zero grade și fierbe la o sută de grade.",
	"Dunărea se varsă în Marea Neagră, prin Delta Dunării.",
	"Îmi place să merg cu bicicleta prin parc în fiecare weekend.",
	"Un an are trei sute șaizeci și cinci de zile.",
	"Mâine avem test la matematică, trebuie să repet tabla înmulțirii.",
	"Ai grijă când treci strada, uită-te mereu în ambele părți.",
	"Munții Carpați sunt foarte frumoși vara și iarna.",
	"Albinele fac mierea și ajută florile să crească.",
	"Pe cer se vede o navă spațială! Sau poate e doar un avion.",
	"Prietenii adevărați își spun mereu adevărul și se ajută.",
	"Cel mai mare ocean de pe Pământ se numește Pacific.",
	"Inima pompează sângele în tot corpul, zi și noapte.",
	"Hai la fotbal după-amiază, dacă termini temele!",
	"Cărțile sunt ca niște prieteni care te învață lucruri noi.",
	"Planetele din sistemul nostru solar sunt opt la număr.",
	"Mi-e foame, mă duc să mănânc o felie de pizza.",
	"Ploaia ajută copacii să crească, dar uită-ți umbrela acasă!",
	"Ce zi frumoasă pentru o plimbare cu familia.",
]

const EN := [
	"Good day! What lovely weather we are having today.",
	"Did you know the Earth goes around the Sun once a year?",
	"I am going to the market to buy apples and fresh bread.",
	"The Moon is the closest object to the Earth in space.",
	"Did you learn something new today? I read about dinosaurs.",
	"Water freezes at zero degrees and boils at one hundred degrees.",
	"I love riding my bike in the park every weekend.",
	"A year has three hundred and sixty five days.",
	"Tomorrow we have a math test, I need to practice my times tables.",
	"Be careful when crossing the street, always look both ways.",
	"Bees make honey and help flowers to grow.",
	"Look at the sky! Is that a spaceship, or just a plane?",
	"True friends always tell the truth and help each other.",
	"The biggest ocean on Earth is called the Pacific.",
	"The heart pumps blood through the whole body, day and night.",
	"Let us play football this afternoon, if you finish your homework!",
	"Books are like friends that teach you new things.",
	"There are eight planets in our solar system.",
	"I am hungry, I am going to eat a slice of pizza.",
	"Rain helps the trees grow, but do not forget your umbrella!",
	"What a beautiful day for a walk with the family.",
]

static var _voices := {}
static var _t := 4.0
static var enabled := true

static func lines() -> Array:
	return RO if Game.lang == "ro" else EN

static func voice_for(female: bool, seed_v: int) -> String:
	var lang := "ro" if Game.lang == "ro" else "en"
	if not _voices.has(lang):
		_voices[lang] = DisplayServer.tts_get_voices_for_language(lang)
	var vs: Array = _voices[lang]
	if vs.is_empty():
		return ""
	return vs[seed_v % vs.size()]

static func tick(delta: float, arena) -> void:
	if not enabled or arena.player == null or not arena.player.alive:
		return
	_t -= delta
	if _t > 0.0:
		return
	_t = randf_range(7.0, 13.0)
	if DisplayServer.tts_is_speaking():
		return
	var best = null
	var bd := 7.0
	for c in arena.get_tree().get_nodes_in_group("creature"):
		if c is Walker and c.alive and c.talker:
			var d: float = c.global_position.distance_to(arena.player.global_position)
			if d < bd:
				bd = d
				best = c
	if best == null:
		return
	var lang := "ro" if Game.lang == "ro" else "en"
	var voice := voice_for(best.female, best.get_instance_id())
	if voice == "":
		if lang == "ro":
			# fara voce romaneasca: folosim engleza (replici in engleza)
			var ev: Array = DisplayServer.tts_get_voices_for_language("en")
			if ev.is_empty():
				return
			voice = ev[best.get_instance_id() % ev.size()]
			var ln: Array = EN
			DisplayServer.tts_speak(ln[randi() % ln.size()], voice, int(clampf(100.0 - bd * 8.0, 25.0, 100.0)), 1.15 if best.female else 0.9, 1.0)
		return
	var l := lines()
	DisplayServer.tts_speak(l[randi() % l.size()], voice, int(clampf(100.0 - bd * 8.0, 25.0, 100.0)), 1.15 if best.female else 0.9, 1.0)
