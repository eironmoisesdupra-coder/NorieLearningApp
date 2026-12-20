"""Render the Vesper's Vault audition pack without changing app assets."""

from pathlib import Path
import wave

import numpy as np

from generate_adventure_audio import RATE, add, frequency, master, tone


OUTPUT = Path(__file__).resolve().parents[1] / 'build' / 'vesper-audio'
STEP = .25
TAU = 2 * np.pi


def stereo(seconds):
    return np.zeros((round(seconds * RATE), 2), dtype=np.float32)


def reed(note, duration):
    time = np.arange(round(duration * RATE)) / RATE
    phase = TAU * frequency(note) * time + .14 * np.sin(TAU * 5 * time)
    pulse = sum(np.sin(harmonic * phase) / harmonic for harmonic in (1, 3, 5, 7))
    return pulse * np.minimum(time / .04, 1) * np.minimum((duration - time) / .09, 1)


def theme(quiet):
    roots = [38, 36, 34, 33, 38, 41, 36, 38, 34, 36, 38, 33, 34, 31, 33, 38]
    melody = [(62, 65, 69), (67, 64), (65, 62), (61,),
              (62, 69), (72, 69), (67, 64, 60), (62,),
              (70, 69), (67, 72), (74, 72, 69), (73,),
              (70, 65), (67, 62), (64, 61), (62,)]
    length = len(roots) * 6 * STEP
    bus = stereo(length + 2)
    for bar, (root, phrase) in enumerate(zip(roots, melody)):
        start = bar * 6 * STEP
        third = 3 if root in (38, 31) else 4
        add(bus, tone(root, 1.72, 'pad'), start, .24)
        add(bus, tone(45, 1.65, 'pad'), start, .055, .3)
        for tick, interval in enumerate((12, 19, 12 + third, 24, 19, 12 + third)):
            if quiet and tick in (2, 4):
                continue
            add(bus, tone(root + interval, .42), start + tick * STEP,
                .32 if tick % 3 == 0 else .16, (-1) ** tick * .34)
        if quiet:
            continue
        for tick, gain in ((0, .41), (3, .24)):
            add(bus, tone(38, .55, 'bass'), start + tick * STEP, gain)
        for index, note in enumerate(phrase):
            onset = start + (0, 3, 5)[index] * STEP
            duration = (1.22 if len(phrase) == 1 else (.62, .44, .24)[index])
            add(bus, reed(note, duration), onset, .14, .16)
            add(bus, tone(note, duration, 'lead'), onset, .18, -.12)
    loop = bus[:round(length * RATE)]
    loop[:2 * RATE] += bus[len(loop):]
    for delay, gain in ((.049, .13), (.113, .09), (.375, .11)):
        loop += gain * np.roll(loop[:, ::-1], round(delay * RATE), axis=0)
    return master(loop, .065 if quiet else .093, .68, .003, .003)


def texture(kind, duration, rng):
    time = np.arange(round(RATE * duration)) / RATE
    position = time / duration
    noise = rng.normal(size=len(time))
    wind = np.convolve(noise, np.hanning(64) / 5, mode='same')
    if kind == 'roar':
        pitch = 63 + 46 * np.sin(np.pi * position ** .65) + 6 * np.sin(80 * time) + 3 * wind
        phase = TAU * np.cumsum(pitch) / RATE
        sound = np.tanh(2 * np.sin(phase) + np.sin(phase * 2.01) + .5 * wind)
        sound *= .8 + .2 * np.sin(173 * time)
    elif kind == 'fire':
        sound = (wind + .15 * noise + .6 * np.sin(TAU * (110 * time - 18 * time ** 2)))
        sound *= np.minimum(position * 3, 1) * (.85 + .15 * np.sin(49 * time))
    elif kind == 'inhale':
        sound = (wind + .12 * noise) * position ** 2
    else:
        sound = wind * (.4 + .3 * np.sin(42 * time)) + np.sin(TAU * 51 * time)
        sound += .28 * np.sin(TAU * 107 * time + 2 * wind)
    return sound * np.sin(np.pi * position) ** .65


def effects():
    rng = np.random.default_rng(1420)
    for name, duration in [('gate', 1.5), ('roar', 1.9), ('inhale', .72), ('fire', 1.88)]:
        bus = stereo(duration + .26)
        sound = texture(name, duration, rng)
        add(bus, sound, 0, 1)
        add(bus, sound, .084, .24, -.75)
        add(bus, sound, .143, .18, .75)
        yield name, master(bus, .114, .76, .008, .09)
    for name, notes, spacing in [
        ('tap', [57, 64], .032), ('back', [62, 50], .052),
        ('enter', [38, 50, 57, 62], .095), ('seal', [74, 81], .052),
        ('victory', [62, 65, 69, 74, 78, 81, 86], .175),
        ('defeat', [69, 65, 64, 61, 50], .32),
        ('reward', [74, 81, 86, 90], .085),
    ]:
        ending = name in ('victory', 'defeat')
        tail = 1.65 if ending else (.56 if name in ('reward', 'enter') else .15)
        bus = stereo((len(notes) - 1) * spacing + tail)
        for index, note in enumerate(notes):
            onset = index * spacing
            add(bus, tone(note, tail, 'lead' if ending else 'pluck'), onset, .7)
            if ending:
                add(bus, reed(note - 12, tail * .65), onset, .17)
            else:
                add(bus, tone(note + 12, tail * .65), onset, .12)
        yield name, master(bus, .085 if tail < .2 else .11, .72, .002, .016)


def write(name, samples):
    with wave.open(str(OUTPUT / f'{name}.wav'), 'wb') as output:
        output.setparams((2, 2, RATE, 0, 'NONE', 'not compressed'))
        output.writeframes(np.rint(samples * 32767).astype('<i2').tobytes())


def main():
    OUTPUT.mkdir(parents=True, exist_ok=True)
    sounds = dict(effects(), keeper=theme(False), study=theme(True))
    preview = stereo(32)
    preview[:15 * RATE] = sounds['keeper'][:15 * RATE] * .62
    preview[14 * RATE:15 * RATE] *= np.linspace(1, 0, RATE)[:, None]
    preview[14 * RATE:22 * RATE] += sounds['study'][:8 * RATE] * .58
    preview[21 * RATE:22 * RATE] *= np.linspace(1, 0, RATE)[:, None]
    for onset, name in [(0, 'gate'), (3, 'gate'), (5.1, 'roar'), (12, 'enter'),
                        (12.25, 'inhale'), (12.94, 'fire'), (16, 'seal'),
                        (17, 'tap'), (19, 'seal'), (20, 'tap'), (22, 'victory'),
                        (25, 'reward'), (27, 'defeat'), (28.8, 'gate'), (31, 'back')]:
        offset = round(onset * RATE)
        sound = sounds[name]
        preview[offset:offset + len(sound)] += sound
    sounds['preview'] = master(preview, .094, .86, .012, .18)
    for name, samples in sounds.items():
        write(name, samples)
    print(f'Rendered {len(sounds)} WAV files in {OUTPUT}')


if __name__ == '__main__':
    main()