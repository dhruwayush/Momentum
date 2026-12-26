// Keeps a copy of the app, so it opens without a connection. build_app.sh fills
// in the version and the files. A new version takes over the next time the app
// is opened, so files from two versions never mix.
const VERSION = '4f79ef7105d3';
const FILES = ['assets/AssetManifest.bin','assets/AssetManifest.bin.json','assets/FontManifest.json','assets/assets/fonts/HankenGrotesk-Bold.ttf','assets/assets/fonts/HankenGrotesk-ExtraBold.ttf','assets/assets/fonts/HankenGrotesk-Regular.ttf','assets/assets/fonts/HankenGrotesk-SemiBold.ttf','assets/fonts/MaterialIcons-Regular.otf','assets/packages/cupertino_icons/assets/CupertinoIcons.ttf','assets/shaders/ink_sparkle.frag','assets/shaders/stretch_effect.frag','canvaskit/canvaskit.js','canvaskit/canvaskit.wasm','favicon.png','flutter_bootstrap.js','icons/Icon-192.png','icons/Icon-512.png','icons/Icon-maskable-192.png','icons/Icon-maskable-512.png','index.html','main.dart.js','manifest.json','momentum.js','version.json'];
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
