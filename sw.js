const CACHE = 'ladno-00b9feed';
const FILES = ["./", "./index.html", "./manifest.webmanifest", "./logo.png", "./icon-180.png", "./icon-192.png", "./icon-512.png", "./icon-maskable-512.png", "./xlsx.full.min.js", "./demo.json"];
self.addEventListener('install', e => { e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES.map(f => new Request(f, { cache: 'reload' })))).then(() => self.skipWaiting())); });
self.addEventListener('activate', e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener('fetch', e => {
  const req = e.request;
  if (req.method !== 'GET' || new URL(req.url).origin !== location.origin || /sw\.js$/.test(new URL(req.url).pathname)) return;
  const key = req.mode === 'navigate' ? './index.html' : req;
  e.respondWith(caches.open(CACHE).then(async c => {
    const hit = await c.match(key, { ignoreSearch: true });
    // The page itself and the recipe data: always try the network first so updates arrive on the next open.
    if (req.mode === 'navigate' || /(seed|demo)\.json$/.test(new URL(req.url).pathname)) {
      try { const r = await Promise.race([fetch(req, { cache: 'no-cache' }), new Promise((_, no) => setTimeout(no, 4000))]); if (r && r.ok) { c.put(key, r.clone()); return r; } } catch (err) {}
      return hit || new Response('Offline', { status: 503 });
    }
    const net = fetch(req).then(r => { if (r && r.ok) c.put(key, r.clone()); return r; }).catch(() => null);
    if (hit) { e.waitUntil(net); return hit; }
    return (await net) || new Response('Offline', { status: 503 });
  }));
});
