# Lunar phase artwork

Original procedural relief, not a map of the Moon. The camera looks down +Z toward the origin from the positive Z side. Parallel sunlight rotates around a fixed model to simulate the relative geometry of the synodic month. North is up. The model omits eclipses and libration. Fill light makes the dark limb legible; the percentage is the geometric sunlit fraction of the projected disk, not brightness.

From the repository root with C++17, Blender 5.3 and the anatomy viewer dependencies installed:

```powershell
clang++ -std=c++17 -O2 -static scripts/science/moon.cpp -o build/moon.exe
./build/moon.exe build/moon.obj
blender -b --factory-startup --python-exit-code 1 -P scripts/science/moon.py
```

For optional Three.js review, stage the files below and open `/moon/moon.html` on the local preview server. This checks the mesh and light direction, not the Cycles material. Keep this directory out of releases. Three.js is MIT licensed; include its license with the review build.

```powershell
New-Item -ItemType Directory -Force build/vesper-preview/moon
Copy-Item scripts/science/moon.html,build/moon.obj,anatomy_viewer/node_modules/three/build/three.module.js,anatomy_viewer/node_modules/three/build/three.core.js,anatomy_viewer/node_modules/three/examples/jsm/loaders/OBJLoader.js,anatomy_viewer/node_modules/three/LICENSE build/vesper-preview/moon/
```

Only the eight transparent WebPs ship with Flutter. Check frames 0, 2, 4 and 6 for new, right half, full and left half respectively. Run the lunar test in `test/science/science_lesson_player_test.dart` after regeneration.