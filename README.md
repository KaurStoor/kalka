# Kalka

Vabakäe joonistaja arhitektuursete sõlmede visandamiseks (iPad + Apple Pencil, Mac, Windows).
Täiesti autonoomne: ei laadi midagi internetist ega kasuta AI-d; töötab ka ilma võrguta.

**Ava:** https://kaurstoor.github.io/kalka/

## Paigaldamine programmina
- **iPad (Safari):** Jaga → Lisa kuvale Kodu. Avaneb täisekraanil, töötab ilma internetita.
- **Mac / Windows (Chrome või Edge):** aadressiribal „Installi Kalka“ (või menüü → Salvesta ja jaga → Installi). Kalka saab ikooni Docki / Start-menüüsse ja avaneb oma aknas. Failid salvestuvad süsteemi salvestusaknaga otse valitud kausta.

Joonised hoitakse seadmes (brauseri andmebaas); aadressi vahetamisel salvesta joonis enne failina (.json) ja ava uues kohas.

## Ehitamine
`src/kalka.html` on allikas (sama mis Claude'i artefaktis). `./build.sh` teeb sellest `index.html` (manifest, ikoonid, võrguta töö) ja uue versiooninumbriga `sw.js`.
