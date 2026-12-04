// Fetches anatomy models with byte progress and keeps a copy on the device, so
// a model downloads once on the web and then opens offline.
//
// The Android and desktop apps serve models from a loopback server on a new
// port each launch; those files are already local, and a per-port cache would
// only duplicate them, so caching is skipped there.
export const CACHE_NAME = 'norie-anatomy-models-v1';

export function canCache(loc = globalThis.location) {
  const host = loc?.hostname ?? '';
  return typeof caches !== 'undefined' && !['127.0.0.1', 'localhost', '[::1]', ''].includes(host);
}

// Cache key carries the checksum, so a rebuilt model never reuses stale bytes.
export function cacheKey(asset, base) {
  const url = new URL(asset.file, base);
  url.search = `v=${asset.sha256.slice(0, 16)}`;
  return url.href;
}

async function readAll(response, expected, onProgress, signal) {
  const total = Number(response.headers.get('content-length')) || expected || 0;
  if (!response.body?.getReader) {
    const buffer = await response.arrayBuffer();
    onProgress?.(buffer.byteLength, total || buffer.byteLength);
    return buffer;
  }
  const reader = response.body.getReader(), parts = [];
  let received = 0;
  for (;;) {
    if (signal?.aborted) { reader.cancel().catch(() => {}); throw new DOMException('Aborted', 'AbortError'); }
    const { done, value } = await reader.read();
    if (done) break;
    parts.push(value);
    received += value.byteLength;
    onProgress?.(received, Math.max(total, received));
  }
  const bytes = new Uint8Array(received);
  let offset = 0;
  for (const part of parts) { bytes.set(part, offset); offset += part.byteLength; }
  return bytes.buffer;
}

async function digest(buffer) {
  if (!globalThis.crypto?.subtle) return null;
  const hash = new Uint8Array(await crypto.subtle.digest('SHA-256', buffer));
  return [...hash].map(b => b.toString(16).padStart(2, '0')).join('');
}

// Returns { buffer, cached } where cached is true when no download was needed.
export async function loadModelBytes(asset, { base = globalThis.location.href, onProgress, onDownload, signal } = {}) {
  const key = cacheKey(asset, base);
  const useCache = canCache();
  let cache = null;
  if (useCache) {
    try {
      cache = await caches.open(CACHE_NAME);
      const hit = await cache.match(key);
      if (hit) {
        const buffer = await hit.arrayBuffer();
        onProgress?.(buffer.byteLength, buffer.byteLength);
        return { buffer, cached: true };
      }
    } catch { cache = null; }
  }
  onDownload?.(useCache);
  const response = await fetch(key, { signal });
  if (!response.ok) throw Error(`Model request failed (${response.status})`);
  const buffer = await readAll(response, asset.bytes, onProgress, signal);
  if (cache) {
    try {
      // Only keep bytes that match the catalog, and drop older copies of the same file.
      const hash = await digest(buffer);
      if (hash === null || hash === asset.sha256) {
        await cache.put(key, new Response(buffer.slice(0), { headers: { 'content-type': 'model/gltf-binary' } }));
        const file = new URL(asset.file, base).pathname;
        for (const old of await cache.keys()) {
          if (old.url !== key && new URL(old.url).pathname === file) await cache.delete(old);
        }
      }
    } catch { /* Storage full or blocked: the model still opens. */ }
  }
  return { buffer, cached: false };
}
