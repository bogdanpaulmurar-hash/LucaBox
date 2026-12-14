# LucaBox – instrucțiuni

## Instalare (Windows)
1. Descarcă `LucaBox.exe` de la **Releases** (pagina repo-ului, în dreapta).
2. Pune-l în Desktop sau Documente și dă dublu-click. Nu are nevoie de instalare.
3. Dacă Windows avertizează: **More info → Run anyway** (jocul nu e semnat digital).

## Comenzi
| Tastă | Acțiune |
|---|---|
| W A S D | mișcare |
| Mouse | țintire |
| Săgeți | merg la fel ca WASD |
| Click stânga / dreapta | tragi / țintești (zoom; la pușca de asalt și lunetist apare luneta) |
| R | reîncarcă |
| 1-9, rotiță, Q / E | schimbă arma |
| V | schimbă vederea (la persoana a treia / prima) |
| Shift | aleargă |
| Spațiu | sare |
| Esc | pauză |
| G | aruncă o grenadă (explodează după ~2 s, reîncărcare 3 s) |
| Y | urcă / coboară din mașină (în lumea deschisă); la volan: W/S, A/D, Spațiu frână |
| Vehicule (lângă magazin, în lumea deschisă) | Mașină, TIR, autobuz, motocicletă, bicicletă, trotinetă electrică, căruță cu cai, tanc, elicopter. Lângă fiecare apare eticheta cu numele și [Y]. Y urci/cobori, W/S, A/D, Spațiu frână |
| Tanc / elicopter | Y urci. Tanc: mouse țintește tunul, click trage. Elicopter: Spațiu urcă, Ctrl coboară, W/S, A/D; poți coborî doar la sol |
| F | cuțit (taie copaci, sparge pietre, vânează) |
| C / X | mănâncă / bea |
| T | magazin (lângă clădirea MAGAZIN) |
| B | mod construcție (1 lemn, 2 piatră, click = pune, cuțit = sparge) |
| Ctrl / Spațiu | scufundă / urcă (în apă) |

## Cum se joacă
- Alegi arena și numărul de jucători, apoi **Start**. Primul la 15 eliminări sau 5 minute câștigă.
- Lumina „?” din arenă: atinge-o și răspunde la întrebare (tastele 1-4) pentru viață și un fapt nou.
- **Personajul meu**: cap, pălărie, ochelari, culori, nume.
- **Setări**: limba (RO/EN), grafica, mouse, volum, ecran complet, grafică realistă (cere placă video bună).

## Lumea deschisă (supraviețuire)
Din meniu: **Lumea deschisă**, apoi alegi lumea: Insula Tropicală (ocean cu pești și rechini), Pădurea Vânătorilor (lac, căprioare, mistreți, iepuri) sau Orășelul (străzi, clădiri, magazin).
- Ți se face foame și sete; fără mâncare și apă pierzi viață. Sub apă ai aer limitat (~25 s).
- Vânează animale și pești: lasă carne/pește pe care îl iei atingându-l. Mănânci cu **C**, bei cu **X**.
- La **Magazin** vinzi carne, pește, lemn, piatră și cumperi apă, pâine, tratament. Monedele sunt doar în joc (nu se cheltuie bani reali).
- Cu **cuțitul** tai copaci (lemn) și spargi pietre, apoi construiești cu **B**.
- Dacă mori, pierzi jumătate din monede și reapari lângă magazin.
- **Misiuni**: la magazin (T) alegi o misiune (vânătoare, pescuit, tăiat lemne, construit, înot, întrebări, comerț, rechin/căprioare după lume). Progresul apare pe ecran, iar la final primești monede.
- Orb-urile „?” cu întrebări dau și monede.

## Lumea fără margini și clădiri
- În lumea deschisă harta nu se termină: mergi oricât și apar zone noi (pe insulă, ocean).
- În Orășel poți intra în case și blocuri (3 etaje, cu scări-rampă). Mai sunt trafic și pietoni.

## Actualizări
La pornire jocul verifică singur versiunea nouă. Dacă există, apare **Actualizează acum** în meniu (sau descarci manual de la Releases).

## Dacă nu merge
- Sacadat: Setări → Grafică „Mică”.
- Nu pornește: descarcă din nou de la Releases și scrie-ne eroarea.

## Pentru dezvoltare
- Godot 4.4.1. Test: `godot --headless --path . -- --selftest`
- Un push în `main` construiește și publică `.exe`; versiunea e `config/version` în `project.godot`.

## Planificat
Avioane · mașini mai realiste · vedere din interiorul vehiculelor · joc online privat · construit clădiri și tăiat copaci ca în Minecraft · misiuni · joc online privat cu prieteni.


## Nou în 0.9.0
- **N** = garaj: alegi orice vehicul (mașini, tanc, elicopter cu rachete, avion de pasageri, avion de luptă, rachetă spațială, barcă, caiac).
- **Aeroport**: 280 m la est de start (un indicator te îndrumă). Avioane: W/S motor, A/D virează, Spațiu nas sus (decolezi la viteză mare), Ctrl nas jos. Avionul de luptă și elicopterul trag rachete cu click.
- **Rachetă spațială**: Spațiu urcă, peste 600 m ești în spațiu; Ctrl coboară.
- **P** = parașută (din avion, de pe bloc). În lumea sălbatică, pe munte, **P** = parapantă. **Y** în aer = sari cu parașuta.
- Vehiculele se strică la lovituri; la **SERVICE** (lângă magazin) apeși **T** ca să le repari contra monede.
- Sus în colț vezi țara peste care zbori.

## Nou în 0.10.0
- Panou nou în stânga sus: bare pentru foame și sete, monede, inventar pe două coloane cu pătrate colorate, misiunea cu bară de progres.
- Sus în dreapta: țara și ora (cât mai e până se face dimineață sau seară).
- **Somn**: lângă un pat din clădiri, noaptea, apeși **T** și dormi până dimineața.
- Când intri într-o clădire, vederea trece automat la persoana întâi (ca să nu te încurce pereții); când ieși revine.
- Vehicule mai rapide, imaginea se lărgește când mergi repede. Motocicletele, bicicletele, trotinetele și caiacul au șoferul vizibil.

## Nou în 0.12.0
- **Spațiu**: peste 300 m cerul se întunecă; din rachetă vezi Pământul, soarele și luna mare. Meteoriții plutesc în jur: **împușcă-i** (racheta trage cu click) și lasă „Rocă spațială", pe care o vinzi la magazin.
- **M** = harta lumii (7×5 țări, cu semn la locul unde ești).
- **Magazin** extins: mâncare (pizza, tratament medical), materiale de construcție în pachete de 10 (lemn, piatră, cărămidă, sticlă, metal, beton, asfalt), echipament (armură, bocanci de alergat).
- **Construcții**: apasă B, apoi tastele **1–7** aleg materialul.
- Vehicule noi în garaj (**N**) și în trafic: taxi, poliție, ambulanță, pompieri, gunoi, tractor, mașină de curse, dubă.
- 10 misiuni noi: condus, motocicletă, barcă, zbor, spațiu, meteoriți, parașută, distrus mașină, somn, arhitect.

## Nou în 0.13.0
- Pietonii sunt acum oameni animați (merg, aleargă când se sperie, cad când sunt loviți). 12 modele diferite.
- **Invazia dinozaurilor** (misiune la magazin): vin raptori și T-Rex. Elimină-i; lasă „Carne de dinozaur", pe care o vinzi bine la magazin.
- **Tornadă** (misiune): fugi 45 de secunde; te trage și te rănește dacă te prinde.
- **Jetpack Iron Man**: în garaj (**N**), alegi „Jetpack". Spațiu = urci, Shift = viteză mare, Ctrl = cobori. Misiunea „Omul de fier" cere 60 de secunde de zbor.

## Nou în 0.14.0
- **Construcții gata făcute**: în modul B apasă **H**: bloc câte unul → CASĂ întreagă (38 blocuri, cu ușă) → DRUM (6 blocuri). Materialul îl alegi cu 1–7.
- **Cursa orașului** (misiune): treci cu orice vehicul prin 8 stâlpi verzi.
- **Magazin**: muniție întărită (+25% daune) și muniție de elită (+60% daune).

## Nou în 0.15.0
- **Animale de companie** (magazin, 80 monede): pisică, câine, iepure, vulpe, panda, leu, tigru, porc, pinguin sau maimuță, animate, te urmează oriunde. Poți avea până la 3.

## Nou în 0.16.0
- **Ploaie**: din când în când plouă (nu plouă în clădiri și nici sus în aer).
- Spațiul are acum mult mai multe stele în toate direcțiile.

## Nou în 0.17.0
- 5 misiuni noi cu vehicule: pilot de elicopter, pilot de vânătoare, tanchistul, serviciul orașului (taxi/poliție/ambulanță/pompieri/gunoi/dubă), pilot de curse.
- Culori mai bogate și contrast mai bun (aspect mai realist).

## Nou în 0.18.0
- **Jucătorul și boții** sunt acum modele animate (12 aspecte: în „Personajul meu" alegi „Aspect"). „Clasic (cuburi)" păstrează stilul vechi; capetele de animale rămân din cuburi.
- Ecranul reorganizat: mesajele mari sus în mijloc, sfaturile în stânga sub panou, controalele mici jos. Nimic nu mai stă peste personaj.

## Nou în 0.19.0
- Căprioarele, mistreții, iepurii și peștii sunt acum modele animate (merg, stau, înoată).

## Nou în 0.20.0
- **Mașinile erau încetinite** de o greșeală (se frânau la fiecare contact cu solul). Acum merg la viteza reală (mașina 216 km/h, cursă 342 km/h).
- **Blocurile**: canapeaua nu mai blochează ușa.
- **Stâlpi de iluminat** pe drumurile orașului (luminează noaptea).
- **Pumni**: tasta **0**. Arme noi: Kalașnikov, Pușcă de Elită, Plasmă, Railgun, Lansator Dublu, RPG Rapid, Bazooka Uriașă, Pușcă Automată (roata mouse-ului sau Q/E).
- **Harta lumii**: tasta **M**.
- Ecran: viața mai mică, panou compact (arată doar ce ai), lista de arme în dreapta.

## Nou în 0.21.0
- **Grupuri de oameni care povestesc**: 6 cercuri pe trotuarele orașului. Dacă te apropii de un cerc, auzi pe cineva vorbind (replici potrivite pentru 10 ani, cultură generală). Folosește vocile din Windows. Pentru voce în română: Setări Windows, Timp și limbă, Voce, adaugă vocea românească. Fără ea, vorbesc în engleză.
- În Setări poți opri vocile.

## Nou în 0.22.0
- **Salvare automată** în lumea liberă: construcțiile, monedele, inventarul, misiunile terminate și locul unde ești se salvează la 20 de secunde și când ieși din joc, și se încarcă la următoarea intrare în aceeași lume.

## Nou în 0.23.0
- **Paintball** (arenă nouă în „Arene"): fără răni. Loviturile lasă pete de vopsea colorate; după 3 pete ești „marcat" și apari din nou după câteva secunde. Baricade și cutii peste tot.

## Nou în 0.24.0
- **Școala** în oraș (în stânga față de start, clădire cu inscripția ȘCOALA): înăuntru armele și loviturile nu merg. La tablă apeși **T** și răspunzi la întrebări de cultură generală (monede), misiune „Elevul la școală".
- **Parc Lego**: în modul construcție (B) apasă **L**: blocuri Lego nelimitate în 7 culori (tastele 1–7), fără să ai nevoie de materiale. Se salvează. L din nou revine la materiale.

## Nou în 0.25.0
- **Fotbal ⚽** (meniu principal): alegi echipa ta și adversarul (România, Brazilia, Argentina, Germania, Franța, Spania, Italia, Anglia), 5 contra 5, 2 reprize de 2 minute, portari, goluri cu plasă.
- Taste (afișate și în joc, pe marginea stângă): WASD mișcare, Shift sprint, F sau click = șut (ține apăsat = mai tare), E pasă, Q alunecare, V fentă, R roulette, C lob, Spațiu sare, **în aer + F lângă minge = foarfecă**, Tab schimbă jucătorul, Esc pauză.
- Vocile oamenilor din oraș vorbesc doar în română (dacă Windows nu are voce de română, rămân tăcuți; se instalează din Setări Windows > Limbă > Română > Vorbire).

## Nou în 0.26.0 (lumea Oraș)
- **Magazine în care intri** (în centrul orașului, lângă start, plus în alte cartiere): Lidl (mâncare), Kaufland (mâncare + echipament), Dedeman (materiale de construcție), Magazin de animale. Intri pe ușă și apeși **T** înăuntru ca să cumperi.
- **Sala de sport** (stânga-jos de start, vizavi de școală): înăuntru apeși **T** pentru o repetare. La fiecare 10 repetări ai viață maximă +10. Misiune: „Sportivul”.
- **Toate clădirile au ușa deschisă** acum, se poate intra în toate; unele sunt magazine.
- **Cartiere de case** (de ex. la vest de start): fiecare casă are curte cu gard și poartă, canapea, pat (dormi cu T noaptea), bucătărie. Poți construi gard cu B apoi H (mod „GARD cu poartă”).
- **Pădurea dragonilor** (la nord de start, cam 90 m, poartă magică mov): doar tu intri, dragonii nu pot ieși. Scuipă foc, îi poți vâna (carne de dragon se vinde 60). Misiune: „Vânătorul de dragoni”.
- **Magazinul de animale**: animale de casă (câine, pisică, iepuraș, purcel, vulpe, panda, maimuță, pinguin) și sălbatice (leu, tigru, elefant, girafă) care vin într-o cușcă. Accesorii: **cușcă** și **plasă**.
- **K**: pui o cușcă în fața ta (animalul tău din apropiere intră în ea); cu plasă + cușcă prinzi căprioare, mistreți, iepuri sălbatici și îi pui în cușcă. **J**: animalele tale rămân în curte / vin după tine.
- Notă: cuștile și animalele din ele nu se salvează încă între sesiuni.

## Nou în 0.26.1
- Sugestiile de taste (ce poți face acum) apar într-un panou mic în colțul din dreapta-sus, nu mai stau jos. Apar când ești lângă o ușă deschisă, lângă pat, magazin, sală, mașină, în modul de construcție etc.

## Nou în 0.27.0 (grafică nouă din pachetele tale)
- **Personaje noi** (pachetul Quaternius): jucătorul, boții, trecătorii și fotbaliștii folosesc acum modele mai realiste, animate (mers, alergat, moarte). Poți alege aspectul la „Personajul meu” > „Aspect” (casual, costum, muncitor, soldat, doctor, bucătar, cowboy, ninja, pirat, viking, cavaler). Culorile pielii, tricoului, pantalonilor și părului se aplică pe modelul nou.
- Fotbaliștii au tricourile în culorile echipei.
- **Animale noi**: căprioară, taur (în loc de mistreț), vulpe; la magazinul de animale: husky, shiba, cal, vacă, alpaca, măgar, lup (sălbatic, în cușcă).
- Modelele vechi de oameni (Kenney) au fost șterse din joc. Capul de animal rămâne pe corpul „Clasic” (cuburi), pentru că animalele noi nu au capete separate.
- Folderul `assets/incoming` conține pachetele neintegrate încă (oraș, arme, mașini); e ignorat de Godot și nu intră în joc.

## Nou în 0.28.0
- **Fotbal reparat**: terenul e acum pe orizontală și camera e laterală, ca la televizor. Echipa ta atacă spre **dreapta**: W = sus pe ecran, S = jos, D = spre poarta adversă, A = spre poarta ta.
- **Arme noi** (modele Toon Shooter): pistol, mitralieră mică, pușcă de asalt și Kalașnikov, pușcă cu alice, lunetist și pușcă de elită, revolver, lansatoare de rachete.
- Meteoriții din spațiu folosesc acum un model de asteroid real.

## Nou în 0.29.0
- **Texturi reale** (din Downtown City MegaKit) pe pereții clădirilor și pe asfaltul străzilor din oraș, în loc de zgomotul vechi.

## Nou în 0.29.1
- Detalii de stradă din pachetul Downtown: borduri (bollards) și jardiniere pe marginea drumurilor din oraș.

## Nou în 0.30.0 – pachetele primesc rost și misiuni
- **Circuit de karting** (vest de oraș, ~280 m): pistă cu borduri, tribune, garaje, steaguri. 4 karturi la start + 3 karturi conduse de calculator. Fiecare tură îți arată timpul și recordul. Misiunea „Campionul de karting”: 3 ture; dacă termini primul, +100 bonus.
- **Parcul de energie verde** (sud-est): turbine eoliene care se învârt, panouri solare, turn de apă, fabrică. 5 panouri ℹ cu lecții despre energie. Misiunea „Inginerul de energie”.
- **Baza militară de antrenament** (nord-vest): gard, containere, saci de nisip, tanc, turn de apă. Poligon cu 10 ținte care cad când le nimerești (+1 monedă), butoaie care explodează, truse de prim ajutor (+50 viață). Misiunea „Trăgătorul de elită”: 20 de ținte.
- **Noaptea zombilor**: misiune cu zombi de desen animat care vin încet spre tine (10 de eliminat, +3 monede fiecare).
- **Vehicule noi** în garaj: kart, mașină de curse din viitor, excavator. Mașinile distruse aruncă bucăți (bară, ușă, roată).
- **23 de costume noi** la personalizare: vrăjitor, vrăjitoare, elf, goblin, cavaler de aur, vikingă, pirată, ninja, cowgirl, samurai în kimono, bunic/bunică eleganți, cățel Pug, costum de zombi și altele. Pietonii sunt și ei mai variați.

## Nou în 0.31.0
- **Muntele înzăpezit** (nord-est de oraș, ~300 m): munți și dealuri cu zăpadă pe care poți urca, ninsoare, oameni de zăpadă, brazi și o cabană în care poți intra. Misiunea „Alpinistul”: urcă pe vârf (pe jos sau cu jetpack-ul).
- Curțile caselor au acum copaci și jardiniere din kitul de cartier.

## Nou în 0.31.1
- **Reglaj de viteză pentru vehicule**: cât conduci orice vehicul (mașină, moto, barcă, tanc, elicopter, avion) apeși **-** pentru mai încet sau **+** pentru mai tare (20%–200%, din 10 în 10). Se vede în dreapta sus și se păstrează între sesiuni.

## Nou în 0.32.0
- **Ferma** (la sud de oraș, ~140 m): hambare, siloz, moară de vânt, fântână, 6 câmpuri (dovleac, roșii, porumb, morcovi, pepene, salată). Lovește culturile (F cuțit sau pumni) ca să le culegi; fiecare îți spune un fapt despre plantă. Le vinzi la magazin. Misiunea „Fermierul”: 12 legume. Culturile cresc la loc după 1 minut.
- **Muntele înzăpezit**: brazi și stânci cu zăpadă, telescaun, schiori, 3 sănii și un skateboard la start. Misiunea „Săniuța”: 600 m cu sania sau skateboardul.
- **Vehicule noi** în garaj (N): sanie, skateboard, mașină sport (2), SUV, autobuz școlar, tren de mare viteză (cu vagoane), barcă vikingă, velier, vapor de croazieră.
- Legumele apar în inventarul din stânga.

## Credite (CC-BY)
- Sled și Chairlift: Poly by Google; Skier: apelab; Long board: Alex Safayan (Poly Pizza, CC-BY).

## Nou în 0.33.0
- **Dinozauri animați**: velociraptor, T-rex și triceratops (nou) vin în invazia dinozaurilor, cu mers, alergat și mușcat.
- **Viață marină nouă**: rechin, delfini, manta, balenă și 3 feluri de pești, toți animați.
- **Animale de fermă care umblă pe fermă**: vaci, porci, oi, lamă, cal, zebră (animate, nu fug de tine).
- Culorile animalelor sunt puse din cod (la conversia pe laptop s-au pierdut).
- Pachetele rămase în `assets/incoming` (4939 de modele) sunt listate cu idei de misiuni în `assets/incoming/IDEI_MISIUNI.md`.
