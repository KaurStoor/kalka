#!/bin/sh
# Ehitab veebirakenduse: src/kalka.html (sama allikas mis Claude'i artefaktis) → index.html
# + manifest, ikoonid ja võrguta töö (sw.js). Versioon sw.js-is uueneb iga ehitusega.
set -e
cd "$(dirname "$0")"
V=$(date -u +%Y%m%d%H%M%S)
{
cat <<'HEAD'
<!doctype html>
<html lang="et">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="theme-color" content="#fcfcfa">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Kalka">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" href="icons/icon-32.png" sizes="32x32">
<link rel="apple-touch-icon" href="icons/icon-180.png">
</head>
<body>
HEAD
cat src/kalka.html
cat <<'TAIL'
<script>
/* Veebirakendus: võrguta töö, püsiv salvestus, teade uuest versioonist (joonistamist ei katkestata) */
(() => {
  const note = msg => { const t = document.getElementById('toast'); if (!t) return; t.textContent = msg; t.classList.add('show'); setTimeout(() => t.classList.remove('show'), 6000); };
  try { navigator.storage && navigator.storage.persist && navigator.storage.persist(); } catch (_) {}
  if (!('serviceWorker' in navigator) || (location.protocol !== 'https:' && location.hostname !== 'localhost')) return;
  const had = !!navigator.serviceWorker.controller;
  navigator.serviceWorker.register('sw.js').catch(() => {});
  navigator.serviceWorker.addEventListener('controllerchange', () => { if (had) note('Kalka uuendatud – uus versioon avaneb järgmisel käivitusel'); });
})();
</script>
</body>
</html>
TAIL
} > index.html
sed "s/__VERSION__/$V/" sw.template.js > sw.js
echo "index.html + sw.js ($V)"
