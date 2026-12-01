#!/usr/bin/env python3
"""partner_radeq.py config.xml Name --centroids file [--twall 100] [--emis 0.9] [--threshold 1e-6]
                    [--heatflux HeatFlux] [--temperature Temperature] [--read-time dt|0] [--log partner_log.txt]

Partner applying the exact law of SPARTA's `fix surf/temp` (src/fix_surf_temp.cpp:138-148, 240-249, SI units):
    prefactor = 1 / (emis * 5.670374419e-8)
    T = pow(prefactor * q, 0.25)   if q > threshold (1e-6)
    T = twall                       otherwise
Works as first or second participant of a serial scheme and with implicit coupling:
  - initial data: if the config asks for it, writes T = twall before initialize()
  - --read-time dt (default): reads the flux at the end of the current window (the solverdummy pattern; as second
    participant this is the first participant's data of the same window); --read-time 0: at the window start
    (what Phases 4-6 used as FIRST participant: the previous window's data)
  - implicit coupling: checkpoint = the last written T (the law is algebraic; nothing else to restore)
Logs every window/iteration: 'window iteration id q T' with 17 digits."""
import argparse
import numpy as np
import precice

ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name")
ap.add_argument("--centroids", required=True)
ap.add_argument("--twall", type=float, default=100.0); ap.add_argument("--emis", type=float, default=0.9)
ap.add_argument("--threshold", type=float, default=1.0e-6)
ap.add_argument("--heatflux", default="HeatFlux"); ap.add_argument("--temperature", default="Temperature")
ap.add_argument("--read-time", choices=["dt", "0"], default="dt")
ap.add_argument("--own-mesh", default="MR-Mesh"); ap.add_argument("--log", default="partner_log.txt")
a = ap.parse_args()

SB_SI = 5.670374419e-8
prefactor = 1.0 / (a.emis * SB_SI)

rows = [l.split() for l in open(a.centroids) if l.strip() and not l.startswith("#")]
sids = [int(r[0]) for r in rows]
p = precice.Participant(a.name, a.config, 0, 1)
dim = p.get_mesh_dimensions(a.own_mesh)
coords = np.array([[float(v) for v in r[1:1+dim]] for r in rows])
vids = p.set_mesh_vertices(a.own_mesh, coords)
n = len(sids)
T = np.full(n, a.twall)
if p.requires_initial_data():
    p.write_data(a.own_mesh, a.temperature, vids, T)
p.initialize()

log = open(a.log, "w"); log.write("# window iteration id q T\n")
window, it, Tckpt = 1, 0, T.copy()
while p.is_coupling_ongoing():
    if p.requires_writing_checkpoint():
        Tckpt = T.copy()
    dt = p.get_max_time_step_size()
    rt = dt if a.read_time == "dt" else 0.0
    q = np.asarray(p.read_data(a.own_mesh, a.heatflux, vids, rt)).reshape(-1)
    it += 1
    T = np.empty(n)
    for i in range(n):
        qw = float(q[i])
        T[i] = (prefactor * qw) ** 0.25 if qw > a.threshold else a.twall
    p.write_data(a.own_mesh, a.temperature, vids, T)
    for s, qi, Ti in zip(sids, q, T):
        log.write("%d %d %d %.17g %.17g\n" % (window, it, s, qi, Ti))
    p.advance(dt)
    if p.requires_reading_checkpoint():
        T = Tckpt.copy()          # window repeats: restore the state at its start
    else:
        window += 1; it = 0
p.finalize(); log.close()
print("PARTNER: finished after %d windows" % (window - 1), flush=True)
