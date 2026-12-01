#!/usr/bin/env python3
"""partner_meshcheck.py config.xml ParticipantName RemoteMeshName outfile [--dim 2|3] [--probe DataName]

Phase 3 partner: provides NO mesh of its own. It receives the SPARTA mesh through preCICE direct
access (receive-mesh api-access="true"), writes every vertex it sees (preCICE vertex id and
coordinates) to outfile, writes zeros for the probe data on that mesh each window (so the
exchange in the config has a writer), and advances until the coupling ends."""
import sys, argparse
import numpy as np
import precice

ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name"); ap.add_argument("mesh"); ap.add_argument("outfile")
ap.add_argument("--probe", default="Probe")
ap.add_argument("--bbox", type=float, nargs="+", default=None,
                help="access region bounding box xmin xmax ymin ymax [zmin zmax]; default = huge")
a = ap.parse_args()

p = precice.Participant(a.name, a.config, 0, 1)
dim = p.get_mesh_dimensions(a.mesh)
bbox = a.bbox if a.bbox else [-1e30, 1e30] * dim
p.set_mesh_access_region(a.mesh, np.array(bbox, dtype=float))
p.initialize()

ids, coords = p.get_mesh_vertex_ids_and_coordinates(a.mesh)
ids = np.asarray(ids); coords = np.asarray(coords).reshape(-1, dim)
with open(a.outfile, "w") as f:
    f.write("# partner view of mesh %s: nvert %d dim %d\n" % (a.mesh, len(ids), dim))
    for vid, c in zip(ids, coords):
        f.write("%d " % vid + " ".join("%.17g" % v for v in c) + "\n")
print("PARTNER: saw %d vertices of %s (dim %d)" % (len(ids), a.mesh, dim), flush=True)

nwin = 0
while p.is_coupling_ongoing():
    dt = p.get_max_time_step_size()
    p.write_data(a.mesh, a.probe, ids, np.zeros(len(ids)))
    p.advance(dt)
    nwin += 1
p.finalize()
print("PARTNER: finished after %d windows" % nwin, flush=True)
