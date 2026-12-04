import { AtlasScene } from './scene.mjs';
import { validCommand } from './state.mjs';

const params = new URLSearchParams(location.search);
const session = params.get('session') ?? '';
const parentOrigin = params.get('parentOrigin') ?? location.origin;
const status = document.getElementById('status');
const bar = document.getElementById('bar');
const mb = bytes => `${(bytes / 1e6).toFixed(bytes < 1e7 ? 1 : 0)} MB`;
// Text changes only per model, so screen readers are not flooded; the bar shows the percent.
function loadingText({ completed = 0, total = 0, totalBytes = 0, downloading = false, saving = false } = {}) {
  const part = total > 1 ? ` (part ${Math.min(completed + 1, total)} of ${total})` : '';
  if (!downloading || !(totalBytes > 0)) return `Opening 3D model${part}…`;
  return `Downloading 3D model · ${mb(totalBytes)}${part}.${saving ? ' Saved for offline after this.' : ''}`;
}
let atlas;
let closed = false;
const catalogRequest = new AbortController();
function emit(type, payload = {}) {
  if (closed) return;
  const message = { version: 1, session, type, payload };
  if (type === 'loading') {
    status.hidden = false;
    const text = loadingText(payload);
    if (status.textContent !== text) status.textContent = text;
    const percent = payload.totalBytes > 0 ? Math.round(100 * payload.loadedBytes / payload.totalBytes) : 0;
    bar.hidden = !(payload.downloading && payload.totalBytes > 0);
    bar.setAttribute('aria-valuenow', String(percent));
    bar.firstElementChild.style.width = `${percent}%`;
  }
  if (type === 'loaded') { status.hidden = true; bar.hidden = true; }
  if (type === 'error') { status.hidden = false; bar.hidden = true; status.textContent = payload.message; }
  if (window.NorieAtlas?.postMessage) window.NorieAtlas.postMessage(JSON.stringify(message));
  else if (parent !== window) parent.postMessage(JSON.stringify(message), parentOrigin);
  window.dispatchEvent(new CustomEvent('atlas-event', { detail: message }));
}
function receive(value) {
  if (closed) return;
  if (typeof value === 'string') {
    try { value = JSON.parse(value); } catch { return; }
  }
  if (!validCommand(value, session) || !atlas) return;
  Promise.resolve().then(() => {
    if (!closed && !atlas.disposed) return atlas.command(value.type, value.payload);
  }).catch(error => {
    if (closed || atlas.disposed) return;
    console.error('Atlas command failed', error);
    emit('error', { requestId: value.payload?.requestId, message: 'The local anatomy model could not be opened. Retry this view.' });
  });
}
window.norieAtlasCommand = receive;
function onMessage(event) {
  if (event.source === parent && event.origin === parentOrigin) receive(event.data);
}
function onPageHide() {
  if (closed) return;
  closed = true;
  catalogRequest.abort();
  atlas?.dispose();
  window.removeEventListener('message', onMessage);
  window.removeEventListener('pagehide', onPageHide);
  if (window.norieAtlasCommand === receive) delete window.norieAtlasCommand;
}
window.addEventListener('message', onMessage);
window.addEventListener('pagehide', onPageHide);
try {
  const response = await fetch(new URL('atlas-catalog.json', location.href), { signal: catalogRequest.signal });
  if (!response.ok) throw Error('Missing atlas catalog');
  const catalog = await response.json();
  if (closed) throw Error('Atlas closed');
  if (catalog.schemaVersion !== 1) throw Error('Unsupported atlas catalog');
  atlas = new AtlasScene(document.getElementById('anatomy'), catalog, emit);
  status.textContent = 'Choose an anatomy system';
  emit('ready');
} catch (error) {
  if (!closed) {
    console.error('Atlas initialization failed', error);
    emit('error', { message: 'The 3D atlas could not start. Check WebGL support or reopen Anatomy Lab.' });
  }
}
