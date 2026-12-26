// Keeps a copy of the app, so it opens without a connection. build_app.sh fills
// in the version and the files. A new version takes over the next time the app
// is opened, so files from two versions never mix.
const VERSION = '{{version}}';
const FILES = ['{{files}}'];
const APP = `momentum-app-${VERSION}`;
const FONTS = 'momentum-fonts';

self.addEventListener('install', (event) => {
  event.waitUntil((async () => {
    const cache = await caches.open(APP);
    await cache.addAll(FILES.map((file) => new Request(file, { cache: 'no-cache' })));
  })());
});

self.addEventListener('activate', (event) => {
  event.waitUntil((async () => {
    for (const name of await caches.keys()) {
      if (name.startsWith('momentum-') && name !== APP && name !== FONTS) await caches.delete(name);
    }
    await self.clients.claim();
  })());
});

self.addEventListener('fetch', (event) => {
  const { request } = event;
  const url = new URL(request.url);
  if (request.method !== 'GET' || url.origin !== location.origin) return;
  event.respondWith(answer(request, url));
});

async function answer(request, url) {
  const app = await caches.open(APP);
  const saved = await app.match(request.mode === 'navigate' ? 'index.html' : request, { ignoreSearch: true });
  if (saved) return saved;
  if (!url.pathname.startsWith(new URL('fonts/', self.registration.scope).pathname)) return fetch(request);

  const fonts = await caches.open(FONTS);
  const font = await fonts.match(request);
  if (font) return font;
  const response = await fetch(request);
  if (response.ok) await fonts.put(request, response.clone());
  return response;
}
