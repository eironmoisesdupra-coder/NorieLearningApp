const assert = require('node:assert/strict');
const fs = require('node:fs/promises');
const os = require('node:os');
const path = require('node:path');
const { _electron: electron } = require('playwright');

async function main() {
  const profile = await fs.mkdtemp(path.join(os.tmpdir(), 'norie-audio-offline-'));
  const environment = { ...process.env };
  delete environment.ELECTRON_RUN_AS_NODE;
  const application = await electron.launch({
    executablePath: process.env.NORIE_DESKTOP_EXE || path.resolve(__dirname,
      '../../build/windows-desktop/NorieLearning-win32-x64/NorieLearning.exe'),
    env: environment,
    args: ['--test-hidden', `--user-data-dir=${profile}`,
      '--host-resolver-rules=MAP * ~NOTFOUND', '--no-proxy-server'],
    timeout: 60000,
  });
  let page;
  try {
    await application.context().setOffline(true);
    await application.context().addInitScript(() => {
      window.norieAudioEvents = [];
      window.norieAudioPlayers = new Set();
      const play = HTMLMediaElement.prototype.play;
      const pause = HTMLMediaElement.prototype.pause;
      HTMLMediaElement.prototype.play = function () {
        const source = this.src;
        const volume = this.volume;
        window.norieAudioPlayers.add(this);
        window.norieAudioEvents.push({ type: 'attempt', source, volume });
        return play.call(this).then(result => {
          window.norieAudioEvents.push({ type: 'play', source, volume });
          return result;
        }, error => {
          window.norieAudioEvents.push({ type: 'error', source, error: error.name });
          throw error;
        });
      };
      HTMLMediaElement.prototype.pause = function () {
        window.norieAudioEvents.push({ type: 'pause', source: this.src });
        return pause.call(this);
      };
      for (const id of ['complete.v2', 'home.v1', 'learn.v1', 'challenge.v1']) {
        localStorage.setItem(`flutter.norie.tutorial.${id}.complete`, 'true');
      }
    });
    page = await application.firstWindow();
    const browser = await application.context().newCDPSession(page);
    await browser.send('Emulation.setFocusEmulationEnabled', { enabled: true });
    await browser.send('Page.setWebLifecycleState', { state: 'active' });
    await page.setViewportSize({ width: 1000, height: 800 });
    const errors = [];
    page.on('console', message => {
      if (message.type() === 'error') console.error('Renderer:', message.text());
    });
    page.on('requestfailed', request => console.log('Failed request:', request.url(), request.failure()));
    page.on('pageerror', error => errors.push(error.message));
    async function enableAccessibility() {
      await page.waitForSelector('flt-semantics-placeholder', { state: 'attached', timeout: 60000 });
      await page.evaluate(() => document.querySelector('flt-semantics-placeholder').click());
      await page.getByRole('button', { name: 'Home Home', exact: true }).waitFor();
      await page.evaluate(() => window.dispatchEvent(new Event('focus')));
    }
    async function openSettings() {
      await page.getByRole('button', { name: 'Open menu', exact: true }).click();
      await page.waitForTimeout(300);
      await page.mouse.move(100, 350);
      for (let scroll = 0; scroll < 6; scroll++) {
        if (await page.getByText('Settings', { exact: true }).count()) break;
        await page.mouse.wheel(0, 500);
        await page.waitForTimeout(200);
      }
      await page.getByText('Settings', { exact: true }).click();
      // Settings is a hub; sound lives under Sound & music.
      await page.getByRole('button', { name: /^Sound & music/ }).first().click();
      await page.getByRole('button', { name: 'Test Sound', exact: true }).waitFor();
      await page.waitForTimeout(800);
    }
    const key = suffix => `flutter.norie.audio.${suffix}`;
    const correctCount = () => page.evaluate(() => window.norieAudioEvents.filter(
      event => event.type === 'play' && event.source.endsWith('/correct.mp3')).length);
    await page.reload();
    await enableAccessibility();
    const classicMusicManifest = JSON.parse(await fs.readFile(
      path.resolve(__dirname, '../../assets/audio/music-classic-manifest.json'), 'utf8'));
    const classicMusicPaths = classicMusicManifest.tracks.map(track =>
      `/audio/music/${track.file}`);
    const musicManifest = JSON.parse(await fs.readFile(
      path.resolve(__dirname, '../../assets/audio/music-manifest.json'), 'utf8'));
    const classicSfxManifest = JSON.parse(await fs.readFile(
      path.resolve(__dirname, '../../assets/audio/sfx-classic-manifest.json'), 'utf8'));
    const sfxManifest = JSON.parse(await fs.readFile(
      path.resolve(__dirname, '../../assets/audio/sfx-manifest.json'), 'utf8'));
    const decoded = await page.evaluate(async entries => {
      const context = new AudioContext();
      try {
        const results = [];
        for (const entry of entries) {
          const response = await fetch(`assets/assets/audio/${entry.folder}/${entry.file}`);
          if (!response.ok) throw new Error(`Missing bundled audio: ${entry.file}`);
          const audio = await context.decodeAudioData(await response.arrayBuffer());
          const left = audio.getChannelData(0);
          const right = audio.getChannelData(1);
          let peak = 0, power = 0, dc = 0, difference = 0, onset = -1;
          for (let i = 0; i < left.length; i++) {
            peak = Math.max(peak, Math.abs(left[i]), Math.abs(right[i]));
            power += (left[i] ** 2 + right[i] ** 2) / 2;
            dc += left[i];
            difference += Math.abs(left[i] - right[i]);
            if (onset < 0 && Math.max(Math.abs(left[i]), Math.abs(right[i])) > .003) {
              onset = i / audio.sampleRate;
            }
          }
          results.push({ ...entry, duration: audio.duration, peak,
            rms: Math.sqrt(power / left.length), dc: dc / left.length,
            stereoDifference: difference / left.length, onset });
        }
        return results;
      } finally {
        await context.close();
      }
    }, [
      ...classicMusicManifest.tracks.map(track => ({
        ...track, folder: 'music', profile: 'classicMusic',
      })),
      ...musicManifest.tracks.map(track => ({
        ...track, folder: 'music', profile: 'spaceAdventure',
      })),
      ...classicSfxManifest.map(effect => ({
        ...effect, folder: 'sfx/classic', profile: 'classicSfx',
      })),
      ...sfxManifest.map(effect => ({
        ...effect, folder: 'sfx', profile: 'spaceAdventure',
      })),
    ]);
    for (const audio of decoded) {
      assert.ok(Math.abs(audio.duration - audio.seconds) < .1, audio.file);
      const peakValid = audio.profile === 'classicMusic'
        ? audio.peak > .1 && audio.peak <= 1.01
        : audio.peak > .1 && audio.peak < .9;
      assert.ok(peakValid, `${audio.file}: decoded peak level`);
      assert.ok(audio.rms > .025 && audio.rms < .23, `${audio.file}: audible, controlled level`);
      assert.ok(Math.abs(audio.dc) < .005, `${audio.file}: no DC offset`);
      assert.ok(audio.stereoDifference > .0001, `${audio.file}: stereo image`);
      if (audio.profile !== 'classicMusic') {
        assert.ok(audio.onset >= 0 && audio.onset < .04, `${audio.file}: prompt attack`);
      }
    }
    console.log(`PASS: ${decoded.length} bundled recordings decoded offline; durations, levels, stereo and attacks verified`);
    // Semantic buttons bypass Flutter's widget pointer Listener. A real click
    // must still reach the browser gesture capture and prime all six players.
    await page.getByRole('button', { name: 'Learn Learn', exact: true }).click();
    await page.waitForFunction(() => window.norieAudioEvents.filter(
      event => event.type === 'play' && event.source.startsWith('data:audio/wav')).length === 6);
    await page.waitForFunction(paths => window.norieAudioEvents.some(event =>
      event.type === 'play' && paths.some(path => event.source.endsWith(path))),
    classicMusicPaths);
    await openSettings();
    // The Flutter widget test covers selection and persistence; verify the
    // packaged host loads its selected playlist from web preferences.
    await page.evaluate(storageKey =>
      localStorage.setItem(storageKey, JSON.stringify('spaceAdventure')), key('theme'));
    await page.reload();
    await enableAccessibility();
    await page.getByRole('button', { name: 'Learn Learn', exact: true }).click();
    await page.waitForFunction(storageKey =>
      JSON.parse(localStorage.getItem(storageKey)) === 'spaceAdventure', key('theme'));
    await page.waitForFunction(() => window.norieAudioEvents.some(event =>
      event.type === 'play' && event.source.includes('/audio/music/norie_')));
    await openSettings();
    const testSound = page.getByRole('button', { name: 'Test Sound', exact: true });
    async function playTestSound() {
      const bounds = await testSound.boundingBox();
      assert.ok(bounds && bounds.y > 0 && bounds.y + bounds.height < 800);
      await page.mouse.click(bounds.x + bounds.width / 2, bounds.y + bounds.height / 2);
    }
    await playTestSound();
    await page.waitForFunction(() => window.norieAudioEvents.some(event =>
      event.type === 'play' && event.source.endsWith('/correct.mp3') && event.volume > 0));
    console.log('PASS: real accessibility gesture unlocks and decodes bundled correct-answer SFX offline');

    await page.getByRole('switch', { name: 'Sound Effects', exact: true }).click({ force: true });
    await page.waitForFunction(storageKey => localStorage.getItem(storageKey) === 'false', key('sfxEnabled'));
    for (let frame = 0; frame < 30 && await testSound.isEnabled(); frame++) {
      await page.waitForTimeout(50);
    }
    assert.equal(await testSound.isEnabled(), false);
    const mutedCount = await correctCount();
    const mutedEffectCount = await page.evaluate(() => window.norieAudioEvents.filter(
      event => event.type === 'play' && event.source.includes('/audio/sfx/')).length);
    await page.getByRole('switch', { name: /Quiet Music During Lessons/ }).click({ force: true });
    await page.waitForTimeout(250);
    assert.equal(await correctCount(), mutedCount);
    assert.equal(await page.evaluate(() => window.norieAudioEvents.filter(
      event => event.type === 'play' && event.source.includes('/audio/sfx/')).length), mutedEffectCount);
    assert.equal(await page.evaluate(() => [...window.norieAudioPlayers]
      .filter(player => player.src.includes('/audio/sfx/')).every(player => player.paused)), true);
    await page.getByRole('switch', { name: 'Sound Effects', exact: true }).click({ force: true });
    await page.waitForFunction(storageKey => localStorage.getItem(storageKey) === 'true', key('sfxEnabled'));
    for (let frame = 0; frame < 30 && !await testSound.isEnabled(); frame++) {
      await page.waitForTimeout(50);
    }
    assert.equal(await testSound.isEnabled(), true);
    await page.waitForTimeout(200);
    await playTestSound();
    await page.waitForFunction(count => window.norieAudioEvents.filter(event =>
      event.type === 'play' && event.source.endsWith('/correct.mp3')).length > count, mutedCount);
    console.log('PASS: SFX disable stops playback, and re-enable restores playback');

    await page.getByRole('switch', { name: 'Sound Effects', exact: true }).click({ force: true });
    await page.waitForFunction(storageKey => localStorage.getItem(storageKey) === 'false', key('sfxEnabled'));
    await page.reload();
    await enableAccessibility();
    await openSettings();
    assert.equal(await page.evaluate(storageKey => localStorage.getItem(storageKey), key('sfxEnabled')), 'false');
    assert.equal(
      await page.evaluate(storageKey => JSON.parse(localStorage.getItem(storageKey)), key('theme')),
      'spaceAdventure');
    assert.equal(await testSound.isEnabled(), false);
    await playTestSound();
    await page.waitForTimeout(250);
    assert.equal(await correctCount(), 0);
    assert.equal(await page.evaluate(() => window.norieAudioEvents.some(event => event.type === 'error')), false);
    assert.deepEqual(errors, []);
    console.log('PASS: muted SFX preference persists after reload and prevents playback');
  } catch (error) {
    if (page) {
      console.error('Visible UI:', await page.locator('body').innerText());
      console.error('Audio diagnostics:', await page.evaluate(() => window.norieAudioEvents));
      console.error('Media states:', await page.evaluate(() => [...window.norieAudioPlayers].map(player => ({
        source: player.src, currentSource: player.currentSrc, ready: player.readyState,
        network: player.networkState, error: player.error?.message, paused: player.paused,
      }))));
      await page.screenshot({ path: path.resolve(__dirname, '../../build/windows-audio-failure.png'), timeout: 5000 }).catch(() => {});
    }
    throw error;
  } finally {
    await application.close();
  }
}

main().catch(error => { console.error(error); process.exitCode = 1; });
