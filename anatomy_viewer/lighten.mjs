// Makes anatomy models light enough for phones and slow connections.
//
// Several source atlases ship as near triangle soup: every face carries its own
// normals, so vertices are not shared and the simplifier has no edges to
// collapse. Dropping the stored normals lets weld() join the surface, the
// simplifier then works to a triangle budget under a small geometric error,
// and smooth normals are rebuilt on the welded mesh.
//
// The error bound is relative to each mesh's own size, so small structures
// keep their shape; only very dense tessellation is removed.
import { weld, simplify } from '@gltf-transform/functions';

export const TRIANGLE_BUDGET = 300000;
export const MAX_ERROR = 0.002;

export function triangles(doc) {
  let count = 0;
  for (const mesh of doc.getRoot().listMeshes()) {
    for (const prim of mesh.listPrimitives()) {
      const indices = prim.getIndices();
      count += (indices ? indices.getCount() : prim.getAttribute('POSITION')?.getCount() ?? 0) / 3;
    }
  }
  return count;
}

function smoothNormals() {
  return doc => {
    for (const mesh of doc.getRoot().listMeshes()) {
      for (const prim of mesh.listPrimitives()) {
        const position = prim.getAttribute('POSITION'), indices = prim.getIndices();
        if (!position || !indices || prim.getMode() !== 4) continue;
        const p = position.getArray(), index = indices.getArray(), n = new Float32Array(position.getCount() * 3);
        for (let t = 0; t < index.length; t += 3) {
          const a = index[t] * 3, b = index[t + 1] * 3, c = index[t + 2] * 3;
          const ux = p[b] - p[a], uy = p[b + 1] - p[a + 1], uz = p[b + 2] - p[a + 2];
          const vx = p[c] - p[a], vy = p[c + 1] - p[a + 1], vz = p[c + 2] - p[a + 2];
          const nx = uy * vz - uz * vy, ny = uz * vx - ux * vz, nz = ux * vy - uy * vx;
          for (const k of [a, b, c]) { n[k] += nx; n[k + 1] += ny; n[k + 2] += nz; }
        }
        for (let i = 0; i < n.length; i += 3) {
          const length = Math.hypot(n[i], n[i + 1], n[i + 2]);
          if (length > 0) { n[i] /= length; n[i + 1] /= length; n[i + 2] /= length; }
          else n[i + 1] = 1;
        }
        prim.setAttribute('NORMAL', doc.createAccessor().setType('VEC3').setArray(n).setBuffer(position.getBuffer()));
      }
    }
  };
}

// Mutates doc. Call before prune() and meshopt().
export async function lighten(doc, simplifier, { budget = TRIANGLE_BUDGET, error = MAX_ERROR } = {}) {
  for (const mesh of doc.getRoot().listMeshes()) {
    for (const prim of mesh.listPrimitives()) prim.setAttribute('NORMAL', null);
  }
  await doc.transform(weld());
  const before = triangles(doc);
  if (before > budget) await doc.transform(simplify({ simplifier, ratio: budget / before, error }));
  await doc.transform(smoothNormals());
  return { before, after: triangles(doc) };
}
