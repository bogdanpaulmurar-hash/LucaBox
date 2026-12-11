# LucaBox

Un joc 3D original, făcut cu Godot 4. Gratuit, fără cumpărături și fără conturi.

## Cum îl instalezi (Windows)
1. Intră la **Releases** (în dreapta pe pagina repo-ului) și descarcă `LucaBox.exe`.
2. Pune-l într-un folder al tău (ex: Desktop sau Documente) și dă dublu-click.
3. Dacă Windows spune „Windows protected your PC": **More info → Run anyway** (jocul nu e semnat digital).

## Actualizări
La pornire jocul verifică singur dacă există o versiune nouă. Dacă da, apare butonul **Actualizează acum** în meniu.

## Pentru dezvoltare
- Godot 4.4.1 (Compatibility renderer). Deschide folderul în Godot sau rulează `godot --path .`.
- Test automat: `godot --headless --path . -- --selftest`
- Fiecare push în `main` construiește `.exe` și îl publică la Releases, cu versiunea din `project.godot`.
