#!/usr/bin/env python3
"""partner_prescribe.py config.xml Name --centroids file --data Temperature --files file.custom.STEP --nevery N
                        [--surf-ids] [--own-mesh MR-Mesh] [--log partner_sent.txt]

Phase 5 partner: provides a conformal MR-Mesh at the given centroids ('id x y [z]' per line, as
surf_centroids.py prints) and, in window k (k = 1, 2, ...), writes for every element the value found in
the SPARTA custom-attribute file for step (k-1)*nevery (files in the format `custom surf ... file` reads:
header, blank, 'N 1', then 'id value' lines).  So window 1 carries the step-0 values, window 2 the
step-nevery values, etc.  Every value written is logged with 17 digits to --log for cross-checking."""
import argparse
import numpy as np
import precice

ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name")
ap.add_argument("--centroids", required=True)
ap.add_argument("--data", required=True, nargs="+",
                help="Name or Name:c1[-c2] = 1-based value column(s) in the file (default: 1)")
ap.add_argument("--files", required=True, help="pattern with STEP placeholder")
ap.add_argument("--nevery", type=int, required=True)
ap.add_argument("--own-mesh", default="MR-Mesh"); ap.add_argument("--log", default="partner_sent.txt")
a = ap.parse_args()

rows = [l.split() for l in open(a.centroids) if l.strip() and not l.startswith("#")]
sids = [int(r[0]) for r in rows]
p = precice.Participant(a.name, a.config, 0, 1)
dim = p.get_mesh_dimensions(a.own_mesh)
coords = np.array([[float(v) for v in r[1:1+dim]] for r in rows])
vids = p.set_mesh_vertices(a.own_mesh, coords)
fields = []
for spec in a.data:
    name, _, cols = spec.partition(":")
    if cols:
        c1, _, c2 = cols.partition("-"); c1 = int(c1); c2 = int(c2) if c2 else c1
    else:
        c1 = c2 = 1
    fields.append((name, p.get_data_dimensions(a.own_mesh, name), c1 - 1, c2))

def read_values(step):
    vals = {}
    with open(a.files.replace("STEP", str(step))) as f:
        lines = [l.split() for l in f if l.strip() and not l.startswith("#")]
    n, m = int(lines[0][0]), int(lines[0][1])
    for l in lines[1:1+n]:
        vals[int(l[0])] = [float(v) for v in l[1:1+m]]
    return vals

if p.requires_initial_data():
    raise SystemExit("PARTNER: initial data requested by config but not supported by this partner")
p.initialize()
log = open(a.log, "w"); log.write("# window step data id values\n")
k = 0
while p.is_coupling_ongoing():
    k += 1
    step = (k - 1) * a.nevery
    vals = read_values(step)
    for name, ncomp, c1, c2 in fields:
        arr = np.array([vals[s][c1:c2] for s in sids])
        if arr.shape[1] != ncomp:
            raise SystemExit("PARTNER: %s has %d components but columns %d-%d give %d" % (name, ncomp, c1+1, c2, arr.shape[1]))
        p.write_data(a.own_mesh, name, vids, arr if ncomp > 1 else arr[:, 0])
        for s, v in zip(sids, arr):
            log.write("%d %d %s %d " % (k, step, name, s) + " ".join("%.17g" % x for x in v) + "\n")
    dt = p.get_max_time_step_size()
    p.advance(dt)
p.finalize(); log.close()
print("PARTNER: finished after %d windows" % k, flush=True)
