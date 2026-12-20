import math
from pathlib import Path

import bpy
from mathutils import Vector

root = Path(__file__).resolve().parents[2]
output = root / 'assets/science/moon'
output.mkdir(parents=True, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = 'CYCLES'
scene.cycles.samples = 24
scene.cycles.use_denoising = True
scene.render.resolution_x = scene.render.resolution_y = 448
scene.render.resolution_percentage = 100
scene.render.film_transparent = True
scene.render.image_settings.file_format = 'WEBP'
scene.render.image_settings.color_mode = 'RGBA'
scene.render.image_settings.quality = 88
scene.world = bpy.data.worlds.new('Fill')
scene.world.color = (.035, .045, .075)
bpy.ops.wm.obj_import(filepath=str(root / 'build/moon.obj'), forward_axis='Y', up_axis='Z')
moon = bpy.context.object
bpy.ops.object.shade_smooth()
material = bpy.data.materials.new('Illustrative lunar highlands')
material.use_nodes = True
nodes = material.node_tree.nodes
surface = nodes.get('Principled BSDF')
surface.inputs['Roughness'].default_value = .94
noise = nodes.new('ShaderNodeTexNoise')
noise.inputs['Scale'].default_value = 4.8
noise.inputs['Detail'].default_value = 7
ramp = nodes.new('ShaderNodeValToRGB')
low, high = ramp.color_ramp.elements
low.position = .38
low.color = (.13, .15, .19, 1)
high.position = .62
high.color = (.68, .67, .63, 1)
material.node_tree.links.new(noise.outputs['Fac'], ramp.inputs['Fac'])
material.node_tree.links.new(ramp.outputs['Color'], surface.inputs['Base Color'])
moon.data.materials.clear()
moon.data.materials.append(material)
bpy.ops.object.camera_add(location=(0, 0, 5))
scene.camera = bpy.context.object
scene.camera.data.type = 'ORTHO'
scene.camera.data.ortho_scale = 2.1
bpy.ops.object.light_add(type='SUN')
sun = bpy.context.object
sun.data.energy = 6
sun.data.angle = math.radians(.53)
for phase in range(8):
    angle = phase * math.pi / 4
    sun.rotation_euler = Vector((-math.sin(angle), 0, math.cos(angle))).to_track_quat('-Z', 'Y').to_euler()
    scene.render.filepath = str(output / f'{phase}.webp')
    bpy.ops.render.render(write_still=True)