#!/usr/bin/env python3
"""partner_record.py config.xml Name outfile --mode access|mesh --data D1 D2 ... [--centroids file] [--dim 2|3]

Phase 4 partner: records what it receives from SPARTA, writes nothing meaningful back.
  --mode access : receive SPARTA-Mesh with api-access and read the data directly on it (no mapping).
  --mode mesh   : provide MR-Mesh at the centroids listed in --centroids (surf_centroids.py output:
                  'id x y [z]') and read the data mapped onto it (nearest-neighbor, consistent, in the XML).
After every advance() the partner reads each data field at relative time 0 (= the end of the window
just completed) and appends to outfile one line per vertex:
  window x y [z] v(D1)... v(D2)...   (vector data expand to dim components)
"""
import argparse
import numpy as np
import precice

ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name"); ap.add_argument("outfile")
ap.add_argument("--mode", choices=["access", "mesh"], required=True)
ap.add_argument("--data", nargs="+", required=True)
ap.add_argument("--centroids", default=None)
ap.add_argument("--remote-mesh", default="SPARTA-Mesh")
ap.add_argument("--own-mesh", default="MR-Mesh")
a = ap.parse_args()

p = precice.Participant(a.name, a.config, 0, 1)
if a.mode == "access":
    mesh = a.remote_mesh
    dim = p.get_mesh_dimensions(mesh)
    p.set_mesh_access_region(mesh, np.array([-1e30, 1e30] * dim, dtype=float))
else:
    mesh = a.own_mesh
    dim = p.get_mesh_dimensions(mesh)
    rows = [l.split() for l in open(a.centroids) if l.strip() and not l.startswith("#")]
    coords = np.array([[float(v) for v in r[1:1+dim]] for r in rows])
    ids = p.set_mesh_vertices(mesh, coords)
p.initialize()
if a.mode == "access":
    ids, coords = p.get_mesh_vertex_ids_and_coordinates(mesh)
    ids = np.asarray(ids); coords = np.asarray(coords).reshape(-1, dim)
ddims = [p.get_data_dimensions(mesh, d) for d in a.data]
print("PARTNER: mode %s, %d vertices, data %s dims %s" % (a.mode, len(ids), a.data, ddims), flush=True)

f = open(a.outfile, "w")
f.write("# window " + " ".join("xyz"[:dim]) + " " + " ".join(a.data) + "\n")
nwin = 0
while p.is_coupling_ongoing():
    dt = p.get_max_time_step_size()
    p.advance(dt)
    nwin += 1
    vals = [np.asarray(p.read_data(mesh, d, ids, 0.0)).reshape(len(ids), -1) for d in a.data]
    for k in range(len(ids)):
        f.write("%d " % nwin + " ".join("%.17g" % c for c in coords[k]) + " "
                + " ".join("%.17g" % v for vv in vals for v in vv[k]) + "\n")
    f.flush()
p.finalize(); f.close()
print("PARTNER: finished after %d windows" % nwin, flush=True)
