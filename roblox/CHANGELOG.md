# CHANGELOG - Wild Block City (Roblox)

Jocul se construieste direct in Roblox Studio (place 72361899858375); aici sunt doar notele de versiune.

## Studio v179 (nepublicat) - Runda 2: Peles, misiuni, vreme, inchisoare, vami, garaje, mobila
- Castelul Peles era partial in munte si se suprapunea cu Bran: l-am mutat spre est (+62/+30 studs) si l-am asezat pe un soclu pe teren. Muzeu nou Peles (Sala de onoare, arme, biblioteca regala) cu placute RO/EN si poarta de intrare `IntrarePeles`; iesirea te aduce inapoi la poarta.
- Testat in Studio: intrare in muzeu si iesire prin portal. Netestat: aspectul castelului mutat din joc, pozitia portii pe panta (teren la ~74), prompturile pe telefon.
- **Misiune: vanatoare de submarin** (`MissionSubServer`, panouri in `MisiuniSubmarin`): la Odesa, Gdansk, Constanta, Kalamata si Varna, panoul de pe ponton lanseaza un submarin AI langa port (250 lei la scufundare, pauza 4 min, dispare dupa 5 min). Testat: submarinul apare, se misca, explodeaza la HP 0 si e sters. Netestat: plata efectiva a 250 lei (nu am putut lovi cu o arma reala), prompturile pe telefon.
- **Vreme** (`WeatherClient`, doar local pe client): ceata densa in muntii Europei (Y>70, in zona hartii), furtuna cu ploaie si fulgere pe mare deschisa; oras, interioare si muzee raman senine. Testat in Studio: densitate atmosfera 0.32 in oras, 0.50 + ploaie pe mare, 0.62 in munti, 0.32 in muzeu; fara erori. Netestat: aspectul vizual (nu am facut capturi), fulgerele, performanta pe laptop slab. Noaptea: nu am facut un ciclu zi/noapte.
- **Evadarea din inchisoare, mai grea** (`PoliceServer`, `PoliceCams`): pila abia dupa 25 s (nu 6), cheia prietenului vine dupa 25 s, ramane 10 s si se poate cere o data la 3 min; pedeapsa 600 s (nu 300); 3 paznici (nu 2), mai rapizi (12) cu vedere mai larga; dupa iesirea din celula trebuie 3 fragmente de cod din 3 lazi (cautare 2.2 s, 45% sansa de alarma care trimite paznicii) inainte de cartela; 3 camere rotative care dau alarma; daca esti prins pierzi fragmentele. Grafica: beton, gratii ruginite, tuburi fluorescente care palpai, toaleta/chiuveta/saltea in celula, linii galbene, pete, panouri RO/EN.
  Testat in Studio: 3 paznici si 3 prompturi `FragPrompt` legate, camera da alarma in 1.5 s, paznicii prind jucatorul liber; captura din sala arata gratii, lumina, camera, lada. Netestat: luatul efectiv al fragmentelor (prompt-ul nu se poate declansa din script), un traseu complet de evadare cap-coada, echilibrul dificultatii, telefonul.
- Camerele nu mai dau alarma instant: expunerea se aduna (3 unitati, scade incet cand te ascunzi). Masurat in Studio, in picioare in campul camerei: alarma dupa 7.9 / 10.2 / 8.5 s (inainte 1.5 s). Constanta `SPOT_TIME` in `PoliceCams`.
- **Noapte:** ciclul zi/noapte exista deja (`WorldServer`); am adaugat lilieci care zboara in cerc in jurul castelelor Bran si Peles doar noaptea (`WeatherClient`, doar local). Testat: cu ceasul pe 23, 10/10 lilieci vizibili si in miscare, ziua dispar.
- **Vami** (`VamaServer`, folder `Vami`): 6 puncte la granitele Romaniei (Giurgiu-Ruse, Siret, Albita, Nadlac, Calafat-Vidin, Moravita) cu cabina, bariera si panou RO/EN. Plata de 15 lei ridica bariera 9 s; un vehicul care o loveste cu viteza o sparge si primesti stare de urmarit (`Crime`, politia te vede). Testat prin evenimentul `VamaTest`: plata scade 15 lei si deschide bariera, inchidere dupa 9 s, spargerea da `Crime`. Netestat: lovirea reala cu o masina, aspectul, drumurile care duc la posturi (am pus doar o placa de asfalt).
- **Garaje** (`GarajServer`, folder `Garaje`): 5 garaje (orasul vechi, Bran, Constanta, Dunare, Salonic) cu 4 console: Repara 40 lei, Turbo +30% viteza 120 lei (masini: atributul `Top`), Blindaj -45% daune 150 lei (`DmgMul`), Vopsea 20 lei (6 culori). Vehiculul trebuie parcat pe marcajul galben. Testat prin `GarajTest`: reparare 60→100, turbo 75→97.5, a doua montare refuzata, blindaj 40→22 daune, vopsea, refuz fara bani. Netestat: turbo la barci/avioane (doar masini si vehicule cu `VehicleSeat`), aspectul vopselei pe toate modelele, prompturile pe telefon.
- **Mobila noua IKEA** (`FurnData`, apare automat in magazin): semineu cu foc (320), stiva de lemne, masa de cafea, lampadar modern, canapea modulara, noptiera, tablou pe suport, oglinda de podea. Testat: toate 8 se construiesc, apar in `ShopData` (21 articole). Netestat: aspectul in casa (captura blocata de ecranul de start), cumpararea si plasarea cu mouse-ul.
- **Curier international** (`CourierServer`): colet la fiecare garaj, il duci la alt garaj (alta tara/oras) cu limita de timp (distanta/14+45 s, minim 70 s), balizaj galben vizibil de departe, recompensa 80 lei + distanta/25 (max 450) si 30% sansa de trusa. Testat prin `CourierTest`: pornire, livrare (+316 lei + trusa), expirare fara plata, baliza dispare. Netestat: luarea coletului cu promptul, soferit pe distantele reale (cele mai lungi ~6000 studs), telefon.
- Inca nefacute din lista rundei 2: nimic pe lista; ramane testul real pe telefon/multiplayer (nu se poate din Studio).

## Studio v167 (nepublicat) - Harta Europei, vehicule cu viata, nave, curse aeriene, muzeul Bran, trusa, case
- **Harta Europei:** teren, munti, dealuri, paduri si rauri in jurul hartii Romaniei, dupa forma tarilor: Ucraina, Rusia (vest), Moldova, Bulgaria, Serbia, Ungaria, Elvetia, Polonia, Germania, Grecia si Marea Mediterana/Neagra/Baltica (modulul `EuGeo`). Ucraina nu mai e blocata. Padurile apar la rulare, doar langa jucator (`ForestClient`), ca sa nu incarce laptopul. Germania si Elvetia sunt mutate spre nord fata de pozitia reala ca sa incapa.
- **Vehicule cu viata (`VehicleDamage`):** masini, avioane, elicopter, barci, nave si submarine au viata 0..100 (bara pe ecran, fum sub 60%, foc sub 30%). La 0 explodeaza: ocupantii mor si reapar, explozia raneste vehicule si oameni din jur, resturile ard, vehiculul reapare dupa ~14 s. Gloantele, rachetele, tancul si loviturile de viteza ii strica. Reparatie lenta cand sta nefolosit.
- **Barci si flota:** vedeta rapida, iaht, nava de patrulare, distrugator si submarin (`NavyBuilder`, `BoatServer`, `NavyServer`). Tun (click/F) si torpile, submarinul se scufunda cu Q/Ctrl si urca cu Space/E. 7 porturi cu pontoane (Constanta, Varna, Odesa, Pireu, Gdansk, Salonic, Kalamata), nave AI care patruleaza si trag in tine, port = zona sigura 230 studs. Lupte pe mare intre nave AI si jucatori.
- **Parasuta si cadere (`FallServer`, `ParachuteClient`):** daca sari de prea sus si nu deschizi parasuta pierzi viata sau mori (in apa cade mai bland). Parasuta se deschide manual cu Space, F sau butonul CHUTE cat cazi.
- **Curse cu inele pentru avioane (`AirRaceServer`):** doua trasee (peste oras si peste mare), pornire de la panourile de langa pista, multiplayer cu lobby de 15 s, premii in lei dupa loc si timp, locul 1 primeste si o trusa.
- **Castelul Bran, muzeu (`MuseumServer`, `VampireServer`, `MuseumClient`):** 11 sali (hol, camera Reginei Maria, sala armelor, biblioteca, Vlad Tepes si legenda Dracula, sala tronului, instrumente medievale, scara secreta) cu placute RO/EN prudente ca fapte. Cripta cu vampiri prietenosi (nu ataca, vorbesc in baloane). Poarta sigilata duce la Cripta adanca: 5 vampiri puternici si Contele; recompense in lei si truse, protectie 8 s la intrare, se refac dupa 5 minute. Castelul era ingropat in munte si se suprapunea cu Peles; l-am ridicat pe un soclu si am adaugat o poarta noua de intrare langa el.
- **Trusa de prim ajutor:** in rucsac, se foloseste cu tasta Z sau butonul de pe ecran (reface toata viata; nu se consuma daca esti sanatos). Alerta rosie cand viata e mica. 29 de truse de gasit pe harta (aeroport, porturi, castele, muzeu, cripte, oras), se refac dupa 4 minute, maxim 5 in rucsac. Recompense: misiuni, misiuni geografice, locul 1 la curse, dragon, boss-ul din cripta.
- **Case:** cele 12 case au semineu cu foc, stiva de lemne, cos cu busteni, covor, masa joasa, fotoliu, lampadar, pendul, biblioteca, plante, tablouri; afara adapost de lemne, banca, felinare si ghivece (`CasaDecor`, separat de modelele caselor).
- Testat in Studio: explozie masina/avion/elicopter, scufundare submarin, nava AI care urmareste si trage, cursa `oras` terminata (+lei), cadere 300 studs = moarte, portalurile exterior-muzeu-cripta-cripta adanca-inapoi, vampirii prietenosi vorbesc, daune la vampiri adevarati, recompensa mini 45 lei si boss 500 lei + 2 truse, trusa 18→100 viata fara consum la viata plina, nicio eroare in consola.
- Netestat: deschiderea parasutei (input-ul nu se poate simula in Studio), aspectul resturilor dupa explozie, ProximityPrompt-urile pe telefon, ridicarea trusei de pe harta (promptul nu se poate declansa din scripturi), multiplayer real cu 2+ persoane, performanta pe laptopul slab, Peles (nemodificat, ramane partial in munte si se suprapune cu Bran).

## Studio fix butoane tragere (nepublicat, dupa v147)
- Pe telefon real FOC/AUTO/R nu apareau (doar LUNETA). Butoanele sunt acum intr-un ScreenGui propriu `FireGui` (DisplayOrder 40, ancorate jos-dreapta langa butonul de sarit) si vizibilitatea e comandata de un Heartbeat separat (arma in mana / elicopter / vehicul), independent de bucla de camera.
- Testat in Studio cu touch fortat: FOC, R, AUTO, LUNETA vizibile cu arma in mana, pozitii fara suprapuneri. NU testat pe telefon real (cauza exacta a dispararii nu a putut fi reprodusa in Studio).

## Studio v147 (nepublicat) - Tragere noua, trifoi viata/foame/sete, hotbar mic
- **Tragere (ClientMain):** atingerea oriunde pe ecran NU mai trage (era „tragere continua"). Tragi doar cu butonul **FOC** (apasat) sau cu click stanga pe laptop. Buton nou **AUTO** (ON/OFF): trage singur doar cat reticulul e pe o persoana/tinta (reticulul se face rosu), altfel nu trage. „SCOPE" redenumit **LUNETA**.
- **Butoane telefon:** FOC 58, LUNETA 46, AUTO 44, R 44, repozitionate langa butonul de sarit, fara suprapuneri cu bara de arme; apar doar cu o arma in mana (FOC si in vehicul).
- **Trifoi** (`CloverHud`): viata (mare, sus) + foame + sete (mici) ca inele de ceas cu procent; barele vechi (viata, foame/sete) ascunse. Pe telefon sta sub linia de misiune.
- **Hotbar arme (telefon):** casute 46 px in loc de 70, panou ARME mai mic; pumnii au icoana ✊ cand nu au model.
- **Panouri „Misiune/Urca":** apar mai jos pe ecran (PromptLow).
- **Politie:** acum esti CAUTAT si cand tragi cu arma la mai putin de 100 studs de un politist (pe langa ranirea trecatorilor).
- Testat in Studio (cu butoanele touch fortate): fara AUTO si fara apasare, 0 gloante trase; cu AUTO pe un trecator, 15→6 gloante si CAUTAT; trifoiul si bara mica de arme apar. Netestat: pe telefon real, pozitiile butoanelor pe diverse ecrane, inelele la viata mica.

## Studio v145 (nepublicat) - Politia chiar vine dupa tine
- **Cauza:** politistii te vedeau doar la 70 studs cu linie de vedere directa si mergeau in linie dreapta (blocati de cladiri), renuntand la 160 studs.
- **Acum:** „CAUTAT" apare cand ranesti un trecator (Andrei, Maria etc.) sau alt jucator, nu pentru roboti/monstri. Cel mai apropiat politist te urmareste prin oras cu Pathfinding pana la 900 studs; daca e la peste 220 studs vine „ajutor" langa tine (la ~90 studs, din directie intamplatoare). Prins la <5.5 studs → celula.
- Testat: de la 130 studs, politist urmarire → arestat in ~16 s; tragere in civilul „Maria" → Crime + CAUTAT. Netestat: urmarirea in vehicul/jetpack, politia pe telefon.

## Studio v144 (nepublicat) - Misiune pe un singur rand
- `GeoMissionClient`: panoul de misiune (250x62, 3 randuri) a devenit o linie de 215x24, ex. „→ Ploiesti · 1882 km E"; „ALTA" e acum butonul mic ↻ (tasta G merge la fel). Textele „MISIUNE:" si „Directie" au fost scurtate.
- Testat in Studio: linia afiseaza „Barca: Marea Neagra · 2108 km E", dimensiune 215x24. Netestat: pe telefon real, intrebarile quiz (neschimbate).

## Studio v143 (nepublicat) - Tinta pe umar, ☰ in colt, etichete mici peste tot
- **Tinta:** cand tii o arma, camera trece pe „umar" (personajul apare in stanga, CameraOffset 2.4), deci reticulul „+" nu mai e pe capul personajului; reticulul apare doar cu arma in mana (sau in elicopter).
- **Luneta:** cadrul negru nu mai acopera butoanele FOC/R/SARI (desenat sub butoane, mai transparent).
- **☰ meniu** (telefon): mutat in coltul din dreapta-sus (peste bara Roblox, IgnoreGuiInset). Bara de viata coborata ca sa nu mai acopere panoul de misiune.
- **Jetpack:** coloana de butoane (42 px) mutata sus-dreapta, deasupra butonului de sarit.
- **Etichete:** toate etichetele de deasupra (Misiune:, INTRA, Circuit Karturi, case) sunt la jumatate din marime si apar doar la <50 studs; ascunse in vehicul/zbor.
- Testat: jocul porneste fara erori, etichetele sunt vizibil mai mici. **Netestat:** pozitiile pe telefon real (simularea ForceTouch nu a pornit stratul tactil), umarul camerei la tragere, butoane in avion/masini.

## Studio v141 (nepublicat) - Etichete mai mici si mai putine
- Script nou `LabelDiet` (client): etichetele de pe harta (relief, cetati, schi, rauri, paduri, Prahova) si statiile sunt cu 35% mai mici, apar doar de aproape (60-160 studs in loc de 200-900) si **se ascund complet cand esti intr-un vehicul sau zbori** (jetpack/avion).
- Testat: asezat in F16, cele 14 etichete incarcate in jur s-au ascuns. Netestat: aspectul pe telefon real, citirea textului mic.

## Studio v139 (nepublicat) - Ecran curat, tinta, luneta, elicopter cu rachete
- **Jetpack pe telefon:** butoane mici (54 px) intr-o coloana pe marginea dreapta (ZBOR, TURBO, SUS, JOS), fara textul lung de ajutor; bara de combustibil mica sus, sub ELIMINARI.
- **Vehicule:** cat esti asezat, butoanele „Urca" ale altor locuri nu mai apar (SeatedPrompts); eticheta „AVION/MASINA" de pe telefon e ascunsa (suprapunea misiunea).
- **Arme din vehicul:** glontul/racheta ignora vehiculul in care stai (inainte lovea propriul avion si „nu trăgea bine"); urma de glont mai vizibila.
- **Tinta:** pe laptop reticulul urmareste mouse-ul (inainte statea in centru, dar trageai la mouse); tragerea foloseste raza camerei prin pozitia mouse-ului.
- **Luneta:** click dreapta (mentinut) = zoom 30°/12° (Sniper, Marksman, Railgun) cu cadru de luneta si punct rosu; pe telefon buton „SCOPE" langa R.
- **Elicopter:** doua lansatoare de rachete (pod-uri) pe lateral; din scaun, click/FOC trage rachete alternativ stanga-dreapta (14 rachete, reincarcare 4 s), afisate ca „RACHETE n/14".
- Testat in Studio: rachete din elicopter (14→9), zoom luneta 70→30 si revenire la 70. Netestat: butoanele jetpack pe telefon real, butonul SCOPE, tragerea din avion cu rachete reale, aspectul pod-urilor de aproape.

## Studio v135 (nepublicat) - Evadarea din secția de poliție (misiune nouă)
- **Construcție** `WildBlockCity.Politie` la (540,-225): secție cu receptie, birou, celulă cu gratii (8 gratii), pat, perete interior, poartă verde în spate-dreapta, 4 dulapuri, 3 ascunzișuri verzi afară (Soproni vechi, Depou, Cabana din padure).
- **Server** `PoliceServer`: 2 paznici în clădire + 4 polițiști afară (modele cu cap albastru, nume deasupra); patrulează pe trasee. Polițistul care vede că tragi/faci probleme (în 70 studs, linie de vedere) te face „CAUTAT"; te urmărește (21 studs/s vs. mers) și te aresteaza la <5.5 studs. Poti si sa „Joci Evadarea" voluntar de la birou (receptie).
- **Evadare:** in celula primesti **telefon** (meniu automat): **PILA** (mini-joc: apasa TAIE cand marcajul e in zona verde, 5 taieturi; 3 greseli = zgomot, paznicul vine si, daca nu te ascunzi sub pat, pierzi pila 20 s), **HARTA SECRETA** (schita live a sectiei cu tine albastru, paznici rosii, cartela, poarta, dulapuri), **PRIETEN** (dupa 20 s iti arunca cheia in celula, 15 s sa o iei). Apoi: furi **cartela** din birou fara sa te vada paznicii (con de vedere 24 studs; te poti ascunde in dulap), deschizi **poarta verde** → esti CAUTAT, 6 s avans. Fugi si te ascunzi intr-un ascunzis verde 8 s (sau scapi de politisti 40 s) → **+300 lei**. Prins din nou → inapoi in celula; neterminat in 5 min → eliberat.
- Pe ecran: stea „CAUTAT / ARESTAT" si obiectivul curent. Fara violenta.
- Testat in Studio (taste/prompturi simulate): arestare voluntara, deschidere celula (8 gratii), cartela, poarta + stare CAUTAT, ascundere/iesire din ascunzis, arestare de politist (martor), reward +300 dupa 40 s, harta secreta afisata. Netestat: mini-jocul PILA cu clicuri reale, apelul prietenului (cheia), prinderea de paznici, totul pe telefon real.

## Studio v134 (nepublicat) - Urcat in vehicule mai sigur
- Cauze probabile (nereproduse exact): (1) locurile de pasager (`PSeat`) aveau acelasi prompt "Urca" cu tasta E si cel mai apropiat castiga, deci intrai pasager si nu mai puteai conduce; (2) cu Jetpack in mana, tasta E pornea si jetpack-ul.
- Reparat: locurile de pasager au acum tasta **G** (text "Pasager (G)", raza 7); soferul ramane pe **E** (raza 16). Jetpack se porneste acum cu **V** (nu mai E).
- Testat in Studio cu taste simulate: E langa F16 si langa moto → te asezi pe locul soferului, fara erori. Netestat: telefon real si G pentru pasager.

## Studio v133 (nepublicat) - Combustibil jetpack mai mult
- Consum redus ~3.5x: turbo 2/s (~50 s, ~14000 studs), mers 1.2/s (~80 s), plutire 0.4/s (~4 min); refacere 25/s (4 s). Doar modificare de numere, netestat in joc.

## Studio v132 (nepublicat) - Jetpack fara tremur, mai rapid, TURBO intre orase
- Zbor facut cu `LinearVelocity` + `AlignOrientation` (fizica neteda) in loc de setarea pozitiei la fiecare cadru: plutirea e stabila (miscare 0.00 studs/s, testat). Viteze: mers 95, sus/jos 70, **TURBO** 280 studs/s (Shift sau butonul TURBO; zbori unde priveste camera) pentru drumuri lungi intre orase. Combustibil: plutire 1.2/s, mers 4/s, turbo 7/s (~14 s turbo, ~3500 studs).
- Cand se termina combustibilul planezi incet (22 studs/s) pana la sol, nu mai cazi si mori (inainte putea muri la cadere).
- Testat in Studio: urcare ~70 studs/s, plutire stabila, turbo ~264 studs/s, fara erori. Netestat: telefon real si un zbor lung real intre doua orase.

## Studio v130 (nepublicat) - Jetpack cu control sus/jos
- Control nou (in loc de "tine apasat ca sa zbori"): **E** sau butonul **ZBOR** = pornit/oprit; **SUS/JOS** = Space / Ctrl (sau C) pe laptop, butoane SUS/JOS pe telefon; mers cu WASD sau joystick, relativ la camera. Stai pe loc in aer cand nu apesi nimic; la mers te apleci cu capul inainte. Combustibil: 8/s la miscare, 3/s la plutire, se reface cand e oprit; la 0 se opreste.
- Testat in Studio cu taste simulate: E porneste, Space urca (~40 studs/s), W inainte (~58 studs/s, aplecat), Ctrl coboara, E opreste si cazi. Netestat: butoanele ZBOR/SUS/JOS si joystick-ul pe telefon real.

## Studio v129 (nepublicat) - Jetpack in spate + pornire
- Cand alegi Jetpack, apare ca rucsac in spate (`JetpackBack`), nu in mana. Pornire: tine apasat **E** (laptop), click, sau butonul albastru **ZBOR** pe telefon (apare doar cu Jetpack echipat). Flacarile se vad din rucsac. Flacarile se vad doar pentru jucatorul propriu.
- Testat in Studio: rucsac creat (8 piese), mana ascunsa, zbor + flacari, redresare. Netestat: butonul ZBOR pe telefon, tasta E.

## Studio v128 (nepublicat) - Jetpack Iron Man + meteoriti mai lenti
- Jetpack refacut: zbori in directia camerei, culcat cu capul inainte (ca Iron Man), viteza 62, flacari si fum la duze; la eliberare te ridici in picioare. Aspect nou: doua rezervoare, capace rosii, duze, banda albastra neon. Combustibil 100% (-22/s, +14/s la odihna).
- Meteoriti: cad mult mai lent (34/30/27 s in loc de 12/11/10), pornesc de la 230 studs (in raza armelor), sunt mai mari (11), mai putini si mai rari. Arma: **Rocket** (70 dmg, meteoritul are 60 HP = o lovitura) sau **Blaster** (20 dmg = 3 lovituri). Mesajul de misiune spune asta.
- In misiune camera trece automat la persoana I-a (`MeteorCam`), ca sa poti privi spre cer; revine dupa misiune.
- Testat in Studio: zbor 63 studs in 2 s, corp orizontal cu capul inainte, redresare la eliberare, camera persoana I-a la MeteorMode, fara erori. Netestat: o misiune de meteoriti completa si zborul pe telefon.

## Studio v127 (nepublicat) - Fara butoanele 1/2/3
- Scoase butoanele 1/2/3 de pe telefon (`ClientMain`); armele se aleg doar din bara de jos. Netestat in joc (modificare mica, doar stergere de 3 linii).

## Studio v126 (nepublicat) - Tragere din vehicul pe telefon
- In vehicul, pe telefon, ramane butonul FOC (mai mic, 76px, la stanga butoanelor de condus); R, 1/2/3 si bara de arme se ascund. La urcare se echipeaza automat Blaster daca nu tii nicio arma. Tinta ramane crucea din centru.
- Testat in Studio: la urcare se echipeaza Blaster si bara de arme se ascunde. Butonul FOC nu apare pe desktop, deci pozitia/tragerea reala din vehicul pe telefon e netestata.

## Studio v125 (nepublicat) - Clinica, Spa, Plaja, Dormitor + zi dubla
- Zona noua `WildBlockCity.Wellness` langa Campus (x 400-455, z -250..-195): Clinica (Analize, Tratament), Spa (baie), Plaja, Dormitor. Fiecare vizita da +100 lei (pauza 40s per loc, ca sa nu se repete la nesfarsit) si reface viata. Dormitul merge doar noaptea (20:00-05:30), sare la 6:30 si da +100 lei. Script: `ServerScriptService.WellnessServer`.
- Ziua dureaza 40 min in loc de 20 (`WorldServer`, 2400s).
- Telefon: bara de viata si foame/sete mutate sus-stanga (nu mai sunt sub arme). Pozitia exacta a barei de viata netestata pe telefon real.
- Testat in Studio: Analize +100, a doua oara blocat de pauza, somn noaptea +100 si ceas 6:30, fara erori. Netestat: Spa, Plaja, Tratament individual.

## Studio v124 (nepublicat) - Tinta pe telefon
- Pe telefon (fara tastatura) arma trage acum spre **crucea din centrul ecranului** (raza din centru), nu spre locul unde e degetul (inainte, apasand FOC, trăgea spre butonul FOC). Pe laptop ramane tinta cu mouse-ul. Pornit in Studio fara erori; tragerea pe telefon real netestata. In vehicul armele raman ascunse pe telefon.

## Studio v123 (nepublicat) - Harta si in Meniu K
- Buton "Harta Romaniei (M)" adaugat in Meniu K (sectiunea HARTA). Pe telefon harta era deja in grila ☰. Butonul exista si se vede in meniu; harta se deschide prin acelasi comand (UiBus "map"), testat in Studio.

## Studio v122+ (nepublicat) - Taxi doar din meniu
- Butonul galben TAXI sters de pe ecran (ascuns). Taxi se cheama din meniul K ("Cheama taxi (T)"), din grila ☰ pe telefon, sau cu tasta T. Testat in Studio: panoul de taxi se deschide prin meniu, fara erori.

## Studio v121 (nepublicat) - Ecran de telefon mai curat
- Raport de la test pe telefon real: prea multe butoane suprapuse, HARTA acoperita de RUCSAC (aveau aceeasi pozitie), urcatul in masina esua uneori, butoanele de condus acoperite de butonul FOC, semnul Japonia bloca drumul.
- `TouchLayout` (nou, doar telefon/tableta): un singur buton ☰ sus-dreapta; deschide o grila cu Meniu, Harta, Rucsac, Carnet, Decor, Taxi, Garderoba, Admin (butoanele existente sunt mutate in grila, nu copiate). In vehicul se ascund armele (FOC, R, 1/2/3) si bara de arme; textul cu taste dispare.
- Butoane vehicul: SARI/COBORI/ROATA mutate in coloane separate, in dreapta-jos, fara suprapunere cu saritul Roblox; bara de viata a vehiculului mica, sus-stanga.
- `SeatServer`: urcatul reincearca (sare din scaun vechi, dezlipeste NPC, il muta langa scaun daca nu a prins).
- Giratoriile: `Insula`, `Panou`, `StalpPanou` (9 piese) nu mai sunt solide, ca masina sa treaca de semnul Japonia.
- Testat doar in Studio, cu telefon simulat (ForceTouch): grila apare cu butoanele. Netestat pe telefon real: pozitia butoanelor in vehicul, urcatul in masina, podul spre Japonia.

## Studio v119 (nepublicat) - Statiunea Ranca
- `HartaRomaniei.Schi.Ranca`: partie, telescaun, cabina cu inchirieri, gara; intrare noua `Ranca (schi)` in RoCities (apare pe harta M). Pusa la (5453,409), aprox. 45 km la sud-vest de locul real, pentru ca zona reala era ocupata de alte statiuni. Testat: telescaunul te duce sus. Inchirierile nu au fost testate separat aici (acelasi cod ca la celelalte statiuni).
- Nefacute: Balea Lac, Borsa, Harghita Bai. Zonele lor reale sunt ocupate de alte modele (Fagaras/Rupea, Cavnic, Cetati), iar variantele de rezerva cadeau peste alte statiuni sau cetati. Raman pentru o etapa cu locuri mai mici.

## Studio v117 - Optimizare usoara
- Publicare verificata in Creator Hub: v116 (13:50) include harta M.
- CastShadow oprit pe ~3600 de piese (Tari, Prahova, Cetati, Relief, Schi, Litoral, piese mici). StreamingTargetRadius 1024->640, StreamingMinRadius 64->96 (mai putine piese incarcate odata, util pe Intel UHD 620).
- Masurat doar in Studio pe laptop: ~49 fps, ~81.000 instante; nemasurat pe hardware slab real. Fara erori in consola.

## Studio v115+ (publicat in v116) - Harta (M) si controale telefon/consola
- `MapClient`: harta Romaniei (tasta **M**, buton HARTA (M) dreapta-sus, gamepad Select): regiuni, ~65 de rauri, 70+ locuri (alb=oras, albastru=schi, galben=obiective), zona Ucraina marcata interzis, sageata ta galbena. Atingi un loc sau orice punct, sau il alegi din lista din dreapta (merge si cu gamepad): apare sus o sageata cu directia (relativa la camera) si distanta in km, valabila la masina, motocicleta, barca. Se sterge singura la <22 studs sau cu X.
- **Meniul principal a trecut de pe M pe K** (butonul zice MENIU (K)).
- Audit taste: ce avea deja buton pe ecran (Meniu, Admin, Taxi T, Rucsac B, Carnet J, Decor H, arme R/FOC/1-3 pe touch, masini: CAS cu butoane touch pentru sarit/iesire/wheelie, elicopter TLift) a ramas. Adaugat: gamepad Y=meniu, D-pad sus=rucsac, stanga=carnet, dreapta=decor, jos=taxi, Select=harta (prin `UiBus` in ReplicatedStorage client); butoane Roteste/Renunta in panoul Decor (era doar R/Esc); buton "Culoare" pentru Constructor pe touch/gamepad (era doar C); panourile cu taste din stanga se ascund pe touch/gamepad.
- Testat in Studio: harta se construieste (3 s la prima deschidere), tinta si sageata apar, fara erori. Netestat pe telefon/consola reale. Cunoscut: plasarea mobilei si constructorul cer tap/mouse (nu merg doar cu gamepad); armele pe gamepad nu au fost verificate.

## Studio v114+ (nepublicat pana la Alt+P) - Quiz pentru intrare gratuita
- `PassServer`/`PassClient`/`PassEvent`: cand nu ai destui bani la carusel, roata, jocurile de la mare sau inchirieri (schi, ATV etc.), apare oferta "5 intrebari, 3 corecte = o intrare gratuita". 30 de intrebari RO/EN (geografie, matematica, stiinta), 3 variante, amestecate; raspunsul corect ramane pe server. Pauza 45 s intre quiz-uri, o singura intrare gratuita odata (atribut `FreePass`). `pay` din `RoMapServer` si `RentServer` o consuma.
- Testat: fara bani -> oferta -> 5 intrebari -> 3 corecte -> inchiriere gratuita, intrarea se consuma. Nu acopera magazinele (mancare, mobila, arme).

## Studio v111+ (nepublicat pana la Alt+P) - Cetati, Brasov, Valea Prahovei
- `HartaRomaniei.Prahova`: Castelul Bran (pe stanca), Cetatea Rasnov, Castelul Peles + Pelisor + Manastirea Sinaia, orasele mici Sinaia, Busteni (Sfinxul si Crucea Caraiman), Azuga, Predeal (cu Gara), Brasov Vechi (Biserica Neagra, Poarta Schei, Strada Sforii, Turnul Alb, muntele Tampa cu litere BRASOV + telecabina cu prompt `Telescaun`).
- `HartaRomaniei.Cetati`: Alba Carolina (Alba Iulia), Cetatea Oradea, Cetatea Targu Mures, Castelul Miko (Miercurea Ciuc), Cetatea Devei, Cetatuia Cluj, zidurile Sibiului, biserici fortificate (Medias, Reghin, Sfantu Gheorghe), Turnul Dogarilor (Bistrita), Castelul Corvinilor, plus orase noi Sighisoara, Fagaras (cu sant cu apa), Rupea. Fiecare are panou cu nume si an.
- Pista Sinaia (Cota 1400) in `Schi` (telescaun, inchirieri). Gara adaugata la toate statiunile de schi. `RoCities` are acum 71 de locuri (cele noi cu `site=true`).
- Fix: calatoria cu trenul punea jucatorul la y=6 (in munte, la statiuni); acum se calculeaza inaltimea terenului. `RentServer` urmareste si folderele Prahova si Cetati.
- Testat: tren spre Peles, Sighisoara, pista Sinaia (aterizeaza pe teren), telecabina Tampa. Netestat: aspectul cladirilor de aproape (nu am facut capturi), distantele reale (harta e ~1 stud = 300 m, deci Bran-Brasov-Sinaia sunt foarte aproape), telefon, fps pe Intel UHD 620.

## Studio v110 (nepublicat pana la Alt+P) - Canoe si rauri prin orase
- Verificat: toate cele 51 de orase/sate au un rau la ~50-70 m de centru; porturile (prompt `Barca`, tasta E) sunt pe apa (3 mutate: Casva, Targoviste, Mila 23). Flood fill pe terenul real: din fiecare port se ajunge pe apa lata (min ~12 studs) pana la Marea Neagra, deci si cu barca, nu doar cu canoe.
- Nou: prompt `Canoe` (tasta F, gratuit) la fiecare port (52): canoe de lemn, mai mica si mai lenta (viteza 30 fata de 55). `BoatServer` citeste atributul `Top`; sablon `ServerStorage.CanoeTemplate`. Panou deasupra fiecarui port cu numele raului.
- Testat: canoe la Cluj-Napoca (apare pe apa, jucatorul sta in ea). Netestat: o calatorie lunga cu canoe pana la mare, canalele mici ale Deltei, telefon.

## Studio v107+ (nepublicat pana la Alt+P) - Paduri, schi, inchirieri, off-road
- `HartaRomaniei.Paduri`: ~2200 copaci (conifere in munti, foioase la deal), etichete (Padurile Bucovinei, Codrii Vlasiei etc.). Fara copaci in orase si pe litoral.
- `HartaRomaniei.Schi`: 9 statiuni (Poiana Brasov, Predeal, Paltinis, Straja, Vatra Dornei, Semenic, Arieseni, Durau, Cavnic), fiecare cu partie de zapada (jaloane rosu/albastru, kicker, arc START), telescaun (prompt `Telescaun` sus/jos + cabine mobile `SkiLiftServer`), cabana cu tejghea `Inchirieri`, om de zapada. Adaugate si in lista Gara (`RoCities`, cu `ski=true`). Lipsesc din lipsa de loc plan: Sinaia, Ranca, Balea Lac, Borsa, Harghita Bai.
- `RentServer`/`RentClient`/`RentEvent`: meniu de inchirieri langa tejghea (max 28 studs): Schiuri 30, Snowboard 30, Sanie 20, Snowmobil 80, ATV 60, Buggy 70, Off-road 90 lei. Schi/snowboard = echipament pe picioare + viteza 42; vehiculele (sabloane in `ServerStorage.RentTemplates`, clone ale masinilor existente, deci folosesc `CarServer`) apar langa jucator, maxim 2 per jucator, dispar dupa 20 min. Buton "Returneaza".
- Testat: inchirieri (bani scazuti corect, echipament pus, vehicule create), telescaun (jos -> sus). Netestat: condusul efectiv (testul automat nu poate apasa taste), sania/ski pe panta pe telefon, fps pe Intel UHD 620 (acum mult mai multe parti), padurile in cartierele vechi.

## Studio v106 (nepublicat pana la Alt+P) - Misiuni de geografie
- `GeoMissionServer` + `GeoMissionClient`, remote `GeoEvent`. 6 tipuri: du-te in oras (80 lei), intrebare cu reper "in ce oras e..." (40), urca pe varf (150), cu barca pe un rau anume (120), cu barca pana la Marea Neagra (200), intra intr-o tara vecina Moldova/Ungaria/Bulgaria/Serbia (120). Serie: +10 lei per misiune consecutiva (max +50). Banner stanga-sus cu directie si distanta in km; tasta G = alta misiune. Serverul valideaza pozitia; raspunsul la intrebari tot pe server. Fara misiuni spre Ucraina.
- Testat: orase/tari/varfuri/intrebari (platite corect, raspuns gresit refuzat). Netestat: misiunile cu barca (rau/mare), telefon (nu are tasta G, doar butonul ALTA).

## Studio v104 - Delta Dunarii (salvata ca v104; textul vechi spune v103)
- Delta: bratele Chilia, Sulina, Sfantu Gheorghe + 5 canale numite (Sontea, Crisan-Mila 23, Dunavat, Litcov, Gorgova), ~26 canale mici cu meandre, 10 lacuri cu nume (Rosu, Isac, Gorgova, Furtuna etc.), teren de mlastina (Mud), ~200 smocuri de stuf, 18 pelicani pe tarusi, 5 sate pe piloni (Sulina, Sfantu Gheorghe, Crisan, Mila 23, Letea) cu gara si port. Satele apar in lista de orase (acum 51).
- Fix: poligonul Romaniei includea Sulina ca "Ucraina"; extins spre est. Port cu coordonate proprii (BoatX/BoatZ) in RoMapServer.
- Testat: tren Bucuresti -> Sulina, barca la Sulina, fara "Ucraina". Netestat: navigat prin canale mici, aspect de la nivelul solului.

## Studio v102 - Rauri
- 58 de rauri (de la 31): +27 (Timis, Cerna, Nera, Caras, Crisul Alb/Negru, Barcau, Somesul Mare, Aries, Ampoi, Strei, Sebes, Tarnava Mica, Niraj, Raul Negru, Lotru, Oltet, Neajlov, Teleajen, Ramnicul Sarat, Moldova, Suceava, Trotus, Zabala, Tazlau, Bahlui, Vaslui). Toate legate de sistemul care ajunge in Marea Neagra (verificat prin umplere de la mare). Taie munti ca defilee; sub 9 piete de oras s-a refacut pamantul. Etichete cu nume. Raurile mici nu au port propriu (barca se ia din portul orasului, de pe un rau mare). Date in `RoGeo`.

## Studio v101 - Relief
- 29 de masive montane cu nume (Rodna, Calimani, Ceahlau, Harghita, Bucegi, Fagaras, Retezat, Parang, Apuseni, Macin etc.) + 11 varfuri cu inaltimi reale (Moldoveanu 2544 m...); 12 zone de dealuri/podisuri (Subcarpati, Podisul Transilvaniei etc.); 7 campii etichetate. Raurile taie muntii (defilee). Formele geometrice: platouri-masa, vulcan cu crater si lac (Ciomadul), piramida, cupola, defilee (Bicaz, Turzii), dune (Letea), lacuri (Razim, Bicaz, Vidraru, Balea), pestera cu doline.
- Testat: se urca pe Fagaras/Bucegi/Retezat, fara erori in consola. Muntii vechi (v100) raman sub cei noi. Etichetele apar la distanta.

## Studio v99-100 (nepublicat pana la Alt+P) - Romania completa
- Harta refacuta la scara (x 4592..7408, z -960..1000) cu teren real: forma Romaniei, Marea Neagra, Delta, ~31 de rauri (Dunarea, Siret, Mures, Olt, Prut, Somes etc.) legate de mare; Carpati. Geografia e in `ReplicatedStorage.RoGeo`, pozitiile in `RoCities` (generat).
- 46 de localitati (toate resedintele de judet + Reghin, Gurghiu, Casva, Medias, Agarbiciu): piata, cladiri, reper, strada numita, gara (alege orasul din lista), port cu barca (apare doar langa apa; toate raurile duc la mare).
- Granite: Ucraina interzisa (stalpi rosii + panouri; jucatorul/vehiculul e dus inapoi la ultima pozitie sigura); Moldova, Ungaria, Bulgaria, Serbia se pot trece, cu mesaj "harta in constructie, urmeaza misiuni". Pereti invizibili la marginea hartii.
- Litoral Mamaia (meniu: "Litoral (Mamaia)"): plaja cu umbrele si sezlonguri, ponton cu 3 unelte de pescuit, port cu barca, terasa (magazin Terasa la mare), parc de distractii (ringispiel 10 lei, roata mare 15 lei, 3 trambuline, tobogan, 3 jocuri de indemanare 10 lei cu premii server-side).
- Scripturi noi: `RoMapServer`, `RoMapClient`; `TravelServer` (v97) scos. MenuServer: teleport cu RequestStreamAroundAsync.
- Banii adminului: nelimitati (butonul +Bani si "Da tuturor" creeaza bani, nu scad din contul lui) - neschimbat.
- Testat: teleport, barca la Bucuresti, ringispiel, roata mare, ciocan (+premiu, plata verificata), trambulina, mesaje Moldova/Ucraina. Netestat: traseu complet cu barca pana la mare, Roata mare cu mai multi jucatori, telefon, performanta Intel UHD 620.

## Studio v98
- Harta Romaniei: +6 localitati (Oradea, Arad, Reghin, Gurghiu, Agarbiciu, Medias); trenul face acum un ciclu prin toate cele 14. Netestat in joc (doar vedere de sus).

## Studio v97 (nepublicat pana la Alt+P)
- Harta Romaniei (x=6000): Carpati, Dunarea, Delta, Marea Neagra, 8 orase (Cluj-Napoca, Timisoara, Targu Mures, Sibiu, Brasov, Iasi, Bucuresti, Constanta) cu piata, cladiri, monument si strada numita; "tren" intre orase (prompt). Meniu: "Harta Romaniei". Testat teleportul; aspectul doar dintr-o vedere de sus.

## Studio v95-96 (nepublicat pana la Alt+P)
- Mobila: 13 piese (canapea, pat, dulap, TV, etc.), cumparate de la IKEA, plasate/ridicate in casa proprie (tasta H, R = rotire), salvate per casa.
- Cartier comercial (la sud-vest): Vivo Cluj-Napoca, Iulius Mall Iasi, Rivus Mall Ramnicu Valcea, Promenada Mall si Gold Plaza Targu Mures, IKEA cu showroom; toate enterabile, cu magazine si supermarket.
- Nume de strazi reale pe cele 12 drumuri ale orasului + semne la intersectii + eticheta strazii curente (stanga-sus).
- Fix: carnetul/decorul au butoane jos-stanga; ghidul fix din stanga a fost scos (dubla COMENZI).

## Studio v94
- Viteza (Intel UHD 620): umbre oprite pe ~9900 de parti mici/decor, lumini fara umbre si raza maxima 40.
- Educativ: 36 intrebari grele (se deblocheaza dupa 5 raspunsuri corecte la o statie, 40 lei), carnet cu insigne (tasta J), progres salvat (DataStore, doar in jocul publicat).
- Aspect: aer conditionat, antene si rezervoare pe acoperisurile celor 30 de cladiri.

## Studio v92
- Fix: prompt-ul de iesire din casa (tasta E) acoperea "Cumpara casa"; iesirea e acum pe F.
- Ferma mutata la est (se suprapunea cu casele).
- Testat in joc: cumparare/intrare/iesire casa, arma doboara meteoriti, scara se urca.

## Studio v91
- Foame si sete lente, pumni (tasta 1), sange moderat.
- Meteoriti: misiunea "Salveaza Pamantul" (radar in Campus), spatiu extins (stele, planete, asteroizi, gravitatie mica).
- Campus educativ: 9 statii de quiz RO/EN. Ferma cu 8 parcele.

## Studio v88
- 6 arme noi (Revolver, AK, Dubla, Tun, Marksman, Mitraliera); indicatii pe marginile ecranului.

## Studio v87
- Roti care se rotesc, strazi late, magazine + inventar, constructie + case de vanzare, bonus admin, pasageri, tari extinse, F-16 in meniu.
