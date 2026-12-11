import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import {test} from 'node:test';

const origin = 'https://example.test';
const base = `${origin}/NorieLearningApp/`;
const source = readFileSync(new URL('../branding/web/norie-sw.js', import.meta.url), 'utf8');

const sha = 'ab'.repeat(32);
const modelUrl = `${base}assets/assets/anatomy/female-reproductive.glb?v=${sha.slice(0, 16)}`;

function worker({failAsset = '', windowCount = 1, waiting = false, store = new Map(), catalogSha = sha, requests = [], extras = []} = {}) {
  const handlers = new Map();
  let online = true;
  const key = request => new URL(typeof request === 'string' ? request : request.url, base).href;
  const open = name => {
    if (!store.has(name)) store.set(name, new Map());
    const entries = store.get(name);
    return {
      put: async (request, response) => entries.set(key(request), response.clone()),
      match: async request => entries.get(key(request))?.clone(),
      keys: async () => [...entries.keys()].map(url => ({url})),
      delete: async request => entries.delete(key(request)),
    };
  };
  const cacheName = 'norie-offline-__NORIE_BUILD_SHA__';
  const entries = new Proxy(new Map(), {get: (_, prop) => {
    const map = store.get(cacheName) ?? new Map();
    const value = map[prop];
    return typeof value === 'function' ? value.bind(map) : value;
  }});
  let skipped = 0;
  const deleted = [];
  const clients = Array.from({length: windowCount}, (_, index) => ({id: `client-${index}`, url: base, postMessage() {}}));
  const self = {
    location: {origin},
    registration: {scope: base},
    clients: {matchAll: async options => waiting && !options.includeUncontrolled ? [] : clients},
    skipWaiting: async () => {skipped++;},
    addEventListener: (name, handler) => handlers.set(name, handler),
  };
  const code = source.replace('/*__NORIE_EXTRA_ASSETS__*/', extras.map(path => JSON.stringify(path)).join(',\n'));
  vm.runInNewContext(code, {
    self, URL, Request, console,
    caches: {open: async name => open(name), keys: async () => ['norie-offline-old', cacheName], delete: async name => {deleted.push(name); return true;}},
    fetch: async request => {
      requests.push(key(request));
      if (!online) throw new Error('offline');
      if (key(request).includes(failAsset) && failAsset) return new Response('missing', {status: 404});
      if (key(request).endsWith('atlas-catalog.json')) return new Response(JSON.stringify({schemaVersion: 1, assets: [{file: 'female-reproductive.glb', sha256: catalogSha}]}));
      return new Response(`asset:${key(request)}`, {status: 200});
    },
  });
  return {
    entries,
    install: async () => {
      let completion;
      handlers.get('install')({waitUntil: promise => completion = promise});
      await completion;
    },
    goOffline: () => online = false,
    fetch: request => {
      let response;
      handlers.get('fetch')({request, respondWith: promise => response = promise});
      return response;
    },
    message: async (data, source = clients[0]) => {
      let completion = Promise.resolve();
      handlers.get('message')({data, source, waitUntil: promise => completion = promise});
      await completion;
    },
    deleted,
    get skipped() {return skipped;},
  };
}

test('detailed atlas models are mandatory before offline installation succeeds', async () => {
  const app = worker();
  await app.install();
  app.goOffline();
  const response = await app.fetch(new Request(modelUrl));
  assert.equal(response.status, 200);
  const broken = worker({failAsset: 'female-reproductive.glb'});
  await assert.rejects(broken.install(), /Offline prerequisite failed/);
});

test('an app update does not download unchanged anatomy models again', async () => {
  const store = new Map();
  await worker({store}).install();
  const requests = [];
  await worker({store, requests}).install();
  assert.equal(requests.some(url => url.includes('.glb?v=')), false);
  const changed = [];
  await worker({store, requests: changed, catalogSha: 'cd'.repeat(32)}).install();
  assert.equal(changed.filter(url => url.includes('female-reproductive.glb?v=')).length, 1);
});

test('the deploy asset list never downloads atlas models a second time', async () => {
  const requests = [];
  await worker({requests, extras: ['./assets/assets/anatomy/female-reproductive.glb', './assets/assets/fonts/extra.ttf']}).install();
  assert.equal(requests.filter(url => url.includes('female-reproductive.glb')).length, 1);
  assert.equal(requests.some(url => url.endsWith('fonts/extra.ttf')), true);
});

test('models the current build no longer uses are removed once the new client runs', async () => {
  const store = new Map();
  await worker({store}).install();
  const updated = worker({store, catalogSha: 'cd'.repeat(32)});
  await updated.install();
  assert.equal(store.get('norie-anatomy-models-v1').size, 2);
  await updated.message({type: 'NORIE_CLIENT_READY', build: '__NORIE_BUILD_SHA__'});
  assert.deepEqual([...store.get('norie-anatomy-models-v1').keys()],
    [`${base}assets/assets/anatomy/female-reproductive.glb?v=${'cd'.repeat(8)}`]);
});

test('organ atlas is cached before the learner opens Anatomy Lab', async () => {
  const app = worker();
  await app.install();
  app.goOffline();
  const response = await app.fetch(new Request(`${base}assets/assets/anatomy/anatomy-organs.glb`));
  assert.equal(response.status, 200);
});

test('both audio themes remain available after the app goes offline', async () => {
  const app = worker();
  await app.install();
  app.goOffline();
  for (const file of ['sfx/classic/correct.mp3', 'sfx/ui_tap.mp3']) {
    const response = await app.fetch(new Request(`${base}assets/assets/audio/${file}`));
    assert.equal(response.status, 200, file);
  }
});

test('cached Flutter bootstrap works offline with the build query', async () => {
  const app = worker();
  await app.install();
  app.goOffline();
  const response = await app.fetch(new Request(`${base}flutter_bootstrap.js?v=build123`));
  assert.equal(response.status, 200);
});

test('authenticated cloud requests never enter the public app cache', async () => {
  const app = worker();
  await app.install();
  const response = app.fetch(new Request('https://project.supabase.co/rest/v1/study_sets'));
  if (response) await response;
  assert.equal(response, undefined);
  assert.equal([...app.entries.keys()].some(url => url.includes('supabase.co')), false);
});

test('a browser navigation request can reload the app offline', async () => {
  const app = worker();
  await app.install();
  app.goOffline();
  // Browsers create navigate-mode requests; Request constructors forbid them.
  const request = {url: base, method: 'GET', mode: 'navigate', headers: new Headers(), credentials: 'include', redirect: 'manual'};
  const response = await app.fetch(request);
  assert.equal(response.status, 200);
});


test('update activation waits for other tabs and cleanup waits for the new client', async () => {
  const blocked = worker({windowCount: 2});
  let blockedMessage;
  const source = {id: 'client-0', postMessage: message => blockedMessage = message};
  await blocked.message({type: 'NORIE_ACTIVATE_UPDATE'}, source);
  assert.equal(blocked.skipped, 0);
  assert.equal(blockedMessage?.type, 'NORIE_UPDATE_BLOCKED_MULTITAB');
  assert.deepEqual(blocked.deleted, []);

  const safe = worker({windowCount: 1});
  await safe.message({type: 'NORIE_ACTIVATE_UPDATE'});
  assert.equal(safe.skipped, 1);
  assert.deepEqual(safe.deleted, []);
  await safe.message({type: 'NORIE_CLIENT_READY', build: '__NORIE_BUILD_SHA__'});
  assert.deepEqual(safe.deleted, ['norie-offline-old']);
});

test('waiting worker counts uncontrolled tabs before activation', async () => {
  const app = worker({windowCount: 2, waiting: true});
  await app.message({type: 'NORIE_ACTIVATE_UPDATE'});
  assert.equal(app.skipped, 0);
});

test('old client readiness cannot delete an old cache needed by another tab', async () => {
  const app = worker({windowCount: 2});
  await app.message({type: 'NORIE_CLIENT_READY', build: 'old'});
  assert.deepEqual(app.deleted, []);
  await app.message({type: 'NORIE_CLIENT_READY', build: '__NORIE_BUILD_SHA__'});
  assert.deepEqual(app.deleted, []);
});
