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
| Click stânga / dreapta | tragi / țintești (zoom) |
| R | reîncarcă |
| 1-9, rotiță, Q / E | schimbă arma |
| V | schimbă vederea (la persoana a treia / prima) |
| Shift | aleargă |
| Spațiu | sare |
| Esc | pauză |

## Cum se joacă
- Alegi arena și numărul de jucători, apoi **Start**. Primul la 15 eliminări sau 5 minute câștigă.
- Lumina „?” din arenă: atinge-o și răspunde la întrebare (tastele 1-4) pentru viață și un fapt nou.
- **Personajul meu**: cap, pălărie, ochelari, culori, nume.
- **Setări**: limba (RO/EN), grafica, mouse, volum, ecran complet, grafică realistă (cere placă video bună).

## Actualizări
La pornire jocul verifică singur versiunea nouă. Dacă există, apare **Actualizează acum** în meniu (sau descarci manual de la Releases).

## Dacă nu merge
- Sacadat: Setări → Grafică „Mică”.
- Nu pornește: descarcă din nou de la Releases și scrie-ne eroarea.

## Pentru dezvoltare
- Godot 4.4.1. Test: `godot --headless --path . -- --selftest`
- Un push în `main` construiește și publică `.exe`; versiunea e `config/version` în `project.godot`.

## Planificat
Grenade · lume deschisă cu străzi și clădiri · vehicule (mașini, tancuri, elicoptere, avioane) · construit clădiri și tăiat copaci ca în Minecraft · misiuni · joc online privat cu prieteni.
