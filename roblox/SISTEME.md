# Wild Block City: sisteme noi (v167)

Codul jocului sta in place-ul din Roblox Studio (cloud), nu in acest repo. Fisierul explica ce scripturi exista, unde sunt obiectele din lume si cum se testeaza. Nimic de aici nu e publicat: publicarea se face manual din Studio (Alt+P).

## Scripturi (Studio)

| Script | Loc | Rol |
|---|---|---|
| `EuGeo` | ReplicatedStorage | proiectia si datele hartii Europei (tari, mari, rauri) |
| `ForestClient` | StarterPlayerScripts | paduri desenate local, doar langa jucator |
| `VehicleDamage` | ServerScriptService | viata, fum, foc, explozie, respawn pentru toate vehiculele |
| `VehHpClient` | StarterPlayerScripts | bara de viata, flash rosu, scuturat camera, mesaje |
| `NavyBuilder` | ServerStorage | construieste vedeta, iaht, nava de patrulare, distrugator, submarin |
| `BoatServer`, `NavyServer`, `NavyClient` | Server / Client | condus nave, tun, torpile, nave AI |
| `FallServer`, `ParachuteClient` | Server / Client | daune la cadere, parasuta manuala |
| `AirRaceServer`, `AirRaceClient` | Server / Client | curse cu inele pentru avioane, multiplayer |
| `BuildKit` | ServerStorage | unelte pentru constructii procedurale (muzeu, cripte, case) |
| `MuseumServer`, `MuseumClient` | Server / Client | portaluri, texte RO/EN pe placute, lumina in muzeu si cripte |
| `VampireServer` | ServerScriptService | vampiri prietenosi (cripta) si vampiri adevarati (cripta adanca) |
| `MedkitServer`, `MedkitClient` | Server / Client | truse de gasit pe harta, buton si tasta Z, alerta de viata mica |

Runda 2 (v170-v179): `WeatherClient` (ceata, furtuna, lilieci), `MissionSubServer` (vanatoare de submarin), `PoliceCams` (camere inchisoare, evadare mai grea in `PoliceServer`), `VamaServer` (6 vami), `GarajServer` (5 garaje), `CourierServer` (colete intre garaje). Obiecte: `Vami`, `Garaje`, `MisiuniSubmarin`, `IntrarePeles`, `Muzeu.Peles`. Evenimente de test in ServerStorage: `SubMissionStart`, `PoliceAlarm`, `VamaTest`, `GarajTest`, `CourierTest`.

`InventoryServer` exporta `shared.GiveItem(jucator, id, numar)`; il folosesc misiunile, cursele, dragonul si boss-ul din cripta ca sa dea truse (`trusa`).

## Obiecte in lume (`workspace.WildBlockCity`)

- `Porturi`, `Navy`, `Boats`: pontoane si nave.
- `CurseAeriene`: doua panouri de pornire langa pista aeroportului.
- `IntrareMuzeu`: poarta noua spre muzeul Bran, in fata castelului.
- `Muzeu` (Muzeu, Cripta, CriptaAdanca): interioarele sunt departe in cer (y 900) ca sa nu se vada din oras. Nu le muta in `Interiors` (InteriorServer cere un `Exit` la fiecare camera).
- `Trusa`: 29 de truse (tag `TrusaPickup`).
- `CasaDecor`: decorul caselor, separat de modelele din `Houses` ca sa nu strice HouseServer/FurnServer.

## Comenzi

- Trusa: tasta Z sau butonul de pe ecran.
- Parasuta: Space, F sau butonul CHUTE cat cazi.
- Nave: tun click/F, torpila R; submarin: Q/Ctrl scufunda, Space/E urca.

## Cum testezi (Studio)

- `execute_luau` are propriul `shared`, deci nu vede `shared.VehDamage`. Pentru teste exista evenimente in ServerStorage: `VehDamageEvent`, `AirRaceJoin`, `MuseumGo` (`:Fire(jucator, "NumePortal")`).
- Input-ul (parasuta, ProximityPrompt) nu se poate simula din scripturi; acestea cer test manual.
- Dupa `start_stop_play false` asteapta cateva secunde inainte de editari.
