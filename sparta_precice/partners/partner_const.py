#!/usr/bin/env python3
"""partner_const.py config.xml Name --centroids file [--T 500] [--heatflux HeatFlux --temperature Temperature]
Phase 7 T7.4 partner: always writes the same temperature; records the flux SPARTA returns in every window and
iteration (so repeated iterations of one window are pure DSMC re-samples at identical boundary values)."""
import argparse
import numpy as np
import precice
ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name"); ap.add_argument("--centroids", required=True)
ap.add_argument("--T", type=float, default=500.0)
ap.add_argument("--heatflux", default="HeatFlux"); ap.add_argument("--temperature", default="Temperature")
ap.add_argument("--own-mesh", default="MR-Mesh"); ap.add_argument("--log", default="partner_log.txt")
a = ap.parse_args()
rows = [l.split() for l in open(a.centroids) if l.strip() and not l.startswith("#")]
sids = [int(r[0]) for r in rows]; n = len(sids)
p = precice.Participant(a.name, a.config, 0, 1)
dim = p.get_mesh_dimensions(a.own_mesh)
coords = np.array([[float(v) for v in r[1:1+dim]] for r in rows])
vids = p.set_mesh_vertices(a.own_mesh, coords)
T = np.full(n, a.T)
if p.requires_initial_data(): p.write_data(a.own_mesh, a.temperature, vids, T)
p.initialize()
log = open(a.log, "w"); log.write("# window iteration id q T\n")
window, it = 1, 0
while p.is_coupling_ongoing():
    p.requires_writing_checkpoint()
    dt = p.get_max_time_step_size()
    q = np.asarray(p.read_data(a.own_mesh, a.heatflux, vids, dt)).reshape(-1)
    it += 1
    p.write_data(a.own_mesh, a.temperature, vids, T)
    for s, qi in zip(sids, q): log.write("%d %d %d %.17g %.17g\n" % (window, it, s, qi, a.T))
    p.advance(dt)
    if p.requires_reading_checkpoint(): pass
    else: window += 1; it = 0
p.finalize(); log.close()
print("PARTNER: finished after %d windows" % (window - 1), flush=True)
