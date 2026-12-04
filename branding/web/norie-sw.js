const CACHE_NAME = 'norie-offline-__NORIE_BUILD_SHA__';
const BUILD_SHA = '__NORIE_BUILD_SHA__';
// Anatomy models live in their own cache, keyed by checksum, shared with the
// atlas viewer (anatomy_viewer/src/model_cache.mjs). App updates then only
// download models that actually changed instead of every model again.
const MODEL_CACHE = 'norie-anatomy-models-v1';
const MODEL_PATH = /\/assets\/assets\/anatomy\/[\w-]+\.glb$/;

function modelKey(asset) {
  return new URL('./assets/assets/anatomy/' + asset.file + '?v=' + asset.sha256.slice(0, 16), self.registration.scope).href;
}

async function currentModelKeys(cache) {
  const response = await cache.match('./assets/assets/anatomy/atlas-catalog.json');
  if (!response) return null;
  const catalog = await response.json();
  return new Set(catalog.assets.map(modelKey));
}

async function appWindows() {
  const windows = await self.clients.matchAll({type: 'window', includeUncontrolled: true});
  return windows.filter(client => client.url?.startsWith(self.registration.scope));
}

const REQUIRED_ASSETS = [
  './',
  './index.html',
  './flutter_bootstrap.js',
  './main.dart.js',
  './manifest.json',
  './norie-updates.mjs',
  './norie-logo.svg',
  './assets/assets/fonts/NorieEmoji.ttf',
  './assets/assets/anatomy/overview-skeleton.glb',
  './assets/assets/anatomy/anatomy-organs.glb',
  './assets/assets/anatomy/atlas-viewer.html',
  './assets/assets/anatomy/atlas-viewer.js',
  './assets/assets/anatomy/atlas-catalog.json',
  './assets/assets/audio/sfx/ui_tap.mp3',
  './assets/assets/audio/sfx/ui_select.mp3',
  './assets/assets/audio/sfx/ui_open.mp3',
  './assets/assets/audio/sfx/ui_back.mp3',
  './assets/assets/audio/sfx/quiz_select.mp3',
  './assets/assets/audio/sfx/correct.mp3',
  './assets/assets/audio/sfx/wrong.mp3',
  './assets/assets/audio/sfx/challenge_start.mp3',
  './assets/assets/audio/sfx/complete.mp3',
  './assets/assets/audio/sfx/achievement.mp3',
  './assets/assets/audio/sfx/level_up.mp3',
  './assets/assets/audio/sfx/perfect.mp3',
  './assets/assets/audio/sfx/classic/ui_tap.mp3',
  './assets/assets/audio/sfx/classic/ui_select.mp3',
  './assets/assets/audio/sfx/classic/ui_open.mp3',
  './assets/assets/audio/sfx/classic/ui_back.mp3',
  './assets/assets/audio/sfx/classic/quiz_select.mp3',
  './assets/assets/audio/sfx/classic/correct.mp3',
  './assets/assets/audio/sfx/classic/wrong.mp3',
  './assets/assets/audio/sfx/classic/challenge_start.mp3',
  './assets/assets/audio/sfx/classic/complete.mp3',
  './assets/assets/audio/sfx/classic/achievement.mp3',
  './assets/assets/audio/sfx/classic/level_up.mp3',
  './assets/assets/audio/sfx/classic/perfect.mp3',
  './assets/packages/model_viewer_plus/assets/model-viewer.min.js',
];

const OPTIONAL_ASSETS = [
  './assets/AssetManifest.bin',
  './assets/AssetManifest.bin.json',
  './assets/FontManifest.json',
  './assets/NOTICES',
  /*__NORIE_EXTRA_ASSETS__*/
];

async function cacheRequired(cache) {
  for (const path of REQUIRED_ASSETS) {
    const response = await fetch(path, { cache: 'reload' });
    if (!response.ok) {
      throw new Error('Offline prerequisite failed: ' + path);
    }
    await cache.put(path, response);
  }
  const catalog = await (await cache.match('./assets/assets/anatomy/atlas-catalog.json')).json();
  if (catalog.schemaVersion !== 1 || !Array.isArray(catalog.assets)) throw new Error('Invalid offline atlas catalog');
  const models = await caches.open(MODEL_CACHE);
  for (const asset of catalog.assets) {
    if (!/^[\w-]+\.glb$/.test(asset.file) || !/^[0-9a-f]{64}$/.test(asset.sha256 ?? '')) {
      throw new Error('Invalid offline atlas filename');
    }
    const key = modelKey(asset);
    if (await models.match(key)) continue;
    const response = await fetch(key, { cache: 'reload' });
    if (!response.ok) throw new Error('Offline prerequisite failed: ./assets/assets/anatomy/' + asset.file);
    await models.put(key, response);
  }
}

async function cacheOptional(cache) {
  await Promise.all(
    OPTIONAL_ASSETS.map(async (path) => {
      // Atlas models are already in MODEL_CACHE; a second copy would double the download.
      if (MODEL_PATH.test(path)) return;
      try {
        if (await cache.match(path)) return;
        const response = await fetch(path, { cache: 'reload' });
        if (response.ok || response.type === 'opaque') {
          await cache.put(path, response);
        }
      } catch (_) {
        // Optional resources can be filled by runtime caching later.
      }
    }),
  );
}

self.addEventListener('install', (event) => {
  event.waitUntil(
    (async () => {
      const cache = await caches.open(CACHE_NAME);
      await cacheRequired(cache);
      await cacheOptional(cache);
    })(),
  );
});

async function deleteOldCaches() {
  const names = await caches.keys();
  await Promise.all(
    names
      .filter((name) => name.startsWith('norie-offline-') && name !== CACHE_NAME)
      .map((name) => caches.delete(name)),
  );
  // Drop models the current build no longer uses.
  const keep = await currentModelKeys(await caches.open(CACHE_NAME));
  if (!keep) return;
  const models = await caches.open(MODEL_CACHE);
  for (const request of await models.keys()) {
    if (!keep.has(request.url)) await models.delete(request);
  }
}

self.addEventListener('message', (event) => {
  if (event.data?.type === 'NORIE_ACTIVATE_UPDATE') {
    event.waitUntil((async () => {
      const windows = await appWindows();
      const otherWindows = windows.filter((client) => client.id !== event.source?.id);
      if (otherWindows.length > 0) {
        event.source?.postMessage({type: 'NORIE_UPDATE_BLOCKED_MULTITAB'});
        return;
      }
      await self.skipWaiting();
    })());
  } else if (event.data?.type === 'NORIE_CLIENT_READY') {
    event.waitUntil((async () => {
      if (event.data.build !== BUILD_SHA) return;
      const windows = await appWindows();
      if (windows.some(client => client.id !== event.source?.id)) return;
      await deleteOldCaches();
    })());
  }
});

self.addEventListener('activate', (event) => {
  // Do not delete the previous cache or claim existing tabs here. Activation
  // follows an explicit learner action; cleanup waits until the reloaded client
  // confirms that the new bundle is running.
  event.waitUntil(Promise.resolve());
});

function normalizedRequest(request) {
  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return request;
  url.search = '';
  // Cache keys only need the URL. Reconstructing a browser navigation request
  // with mode 'navigate' throws and prevents offline page reloads.
  return url.toString();
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;
  // Cloud accounts and AI responses are private and must never be stored in
  // the public app-shell cache. Their local storage is owned by the app.
  if (new URL(request.url).origin !== self.location.origin) return;

  const url = new URL(request.url);
  if (MODEL_PATH.test(url.pathname) && url.searchParams.has('v')) {
    event.respondWith((async () => {
      const models = await caches.open(MODEL_CACHE);
      const cached = await models.match(url.href);
      if (cached) return cached;
      const response = await fetch(request);
      if (response.ok) await models.put(url.href, response.clone());
      return response;
    })());
    return;
  }

  event.respondWith(
    (async () => {
      const cache = await caches.open(CACHE_NAME);
      const normalized = normalizedRequest(request);
      const cached =
        (await cache.match(normalized)) ||
        (await cache.match(request));

      if (cached) {
        return cached;
      }

      try {
        const response = await fetch(request);
        if (
          response.ok ||
          response.type === 'opaque'
        ) {
          await cache.put(normalized, response.clone());
        }
        return response;
      } catch (error) {
        if (request.mode === 'navigate') {
          const fallback =
            (await cache.match('./index.html')) ||
            (await cache.match('./'));
          if (fallback) return fallback;
        }
        throw error;
      }
    })(),
  );
});
