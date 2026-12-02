// Kalka – võrguta töö. Avamisel proovitakse võrgust uusimat (max 3 s), muidu võetakse salvestatud koopia.
const CACHE = 'kalka-20261202163857';
const SHELL = ['./', 'index.html', 'manifest.webmanifest', 'icons/icon-32.png', 'icons/icon-180.png', 'icons/icon-192.png', 'icons/icon-512.png'];
self.addEventListener('install', e => { e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL)).then(() => self.skipWaiting())); });
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k.startsWith('kalka-') && k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET' || new URL(req.url).origin !== location.origin) return;
  e.respondWith((async () => {
    const cache = await caches.open(CACHE);
    const net = fetch(req).then(r => { if (r && r.ok) cache.put(req, r.clone()); return r; });
    const timeout = new Promise(res => setTimeout(res, 3000));
    try { const r = await Promise.race([net, timeout]); if (r) return r; } catch (_) {}
    const hit = await cache.match(req, { ignoreSearch: true }) || (req.mode === 'navigate' && await cache.match('index.html'));
    return hit || net;
  })());
});
