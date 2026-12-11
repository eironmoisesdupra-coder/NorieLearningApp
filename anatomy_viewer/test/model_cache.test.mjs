import test from 'node:test';
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import { cacheKey, canCache, loadModelBytes, CACHE_NAME } from '../src/model_cache.mjs';

function fakeCaches() {
  const stores = new Map();
  return {
    stores,
    async open(name) {
      if (!stores.has(name)) stores.set(name, new Map());
      const store = stores.get(name);
      return {
        async match(key) { const hit = store.get(key); return hit ? new Response(hit) : undefined; },
        async put(key, response) { store.set(key, await response.arrayBuffer()); },
        async keys() { return [...store.keys()].map(url => ({ url })); },
        async delete(request) { store.delete(request.url); },
      };
    },
  };
}

function withGlobals(values, run) {
  const saved = Object.fromEntries(Object.keys(values).map(k => [k, Object.getOwnPropertyDescriptor(globalThis, k)]));
  for (const [k, v] of Object.entries(values)) Object.defineProperty(globalThis, k, { value: v, configurable: true, writable: true });
  return Promise.resolve().then(run).finally(() => {
    for (const [k, d] of Object.entries(saved)) {
      if (d) Object.defineProperty(globalThis, k, d); else delete globalThis[k];
    }
  });
}

const bytes = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8]);
const asset = { file: 'male-skeletal.glb', bytes: bytes.byteLength,
  sha256: crypto.createHash('sha256').update(bytes).digest('hex') };
const base = 'https://norie.example/assets/anatomy/atlas-viewer.html';

test('cache keys carry the model checksum so rebuilt models never reuse old bytes', () => {
  assert.equal(cacheKey(asset, base), `https://norie.example/assets/anatomy/male-skeletal.glb?v=${asset.sha256.slice(0, 16)}`);
  assert.notEqual(cacheKey({ ...asset, sha256: 'f'.repeat(64) }, base), cacheKey(asset, base));
});

test('the app loopback server is never cached, the web is', () => withGlobals({ caches: fakeCaches() }, () => {
  assert.equal(canCache({ hostname: '127.0.0.1' }), false);
  assert.equal(canCache({ hostname: 'localhost' }), false);
  assert.equal(canCache({ hostname: 'eironmoisesdupra-coder.github.io' }), true);
}));

test('a model downloads once with progress, then opens from the device', () => {
  const store = fakeCaches();
  let requests = 0;
  const fetch = async () => { requests++; return new Response(bytes, { headers: { 'content-length': String(bytes.byteLength) } }); };
  return withGlobals({ caches: store, fetch, location: new URL(base) }, async () => {
    const seen = [];
    let downloads = 0;
    const first = await loadModelBytes(asset, { base, onProgress: (r, t) => seen.push([r, t]), onDownload: () => downloads++ });
    assert.equal(first.cached, false);
    assert.deepEqual(new Uint8Array(first.buffer), bytes);
    assert.deepEqual(seen.at(-1), [8, 8]);
    assert.equal(downloads, 1);
    const second = await loadModelBytes(asset, { base, onDownload: () => downloads++ });
    assert.equal(second.cached, true);
    assert.deepEqual(new Uint8Array(second.buffer), bytes);
    assert.equal(requests, 1);
    assert.equal(downloads, 1);
    assert.equal(store.stores.get(CACHE_NAME).size, 1);
  });
});

test('bytes that do not match the catalog are used once but never saved', () => {
  const store = fakeCaches();
  const fetch = async () => new Response(new Uint8Array([9, 9, 9]));
  return withGlobals({ caches: store, fetch, location: new URL(base) }, async () => {
    const result = await loadModelBytes(asset, { base });
    assert.equal(result.cached, false);
    assert.equal(store.stores.get(CACHE_NAME).size, 0);
  });
});

test('a rebuilt model replaces the older saved copy of the same file', () => {
  const store = fakeCaches();
  const other = new Uint8Array([7, 7]);
  const oldAsset = { ...asset, bytes: 2, sha256: crypto.createHash('sha256').update(other).digest('hex') };
  let body = other;
  const fetch = async () => new Response(body);
  return withGlobals({ caches: store, fetch, location: new URL(base) }, async () => {
    await loadModelBytes(oldAsset, { base });
    body = bytes;
    await loadModelBytes(asset, { base });
    const keys = [...store.stores.get(CACHE_NAME).keys()];
    assert.deepEqual(keys, [cacheKey(asset, base)]);
  });
});

test('failed downloads surface an error instead of a blank model', () => withGlobals({ caches: fakeCaches(), fetch: async () => new Response('', { status: 404 }), location: new URL(base) },
  () => assert.rejects(loadModelBytes(asset, { base }), /Model request failed \(404\)/)));
