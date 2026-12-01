#!/usr/bin/env python3
"""partner_mr1d.py config.xml Name --centroids file [--L 0.005 --nodes 20 --rho 280 --cp 1500 --k 0.5 --emis 0.9
                   --T0 300] [--heatflux HeatFlux --temperature Temperature] [--log partner_log.txt]

Phase 7 stand-in material-response solver: per surface element an independent 1-D transient conduction slab of
thickness L (explicit finite differences, substeps chosen for stability), front face receives the DSMC net heat
flux q (W/m2) minus radiative loss emis*sigma*T^4, back face adiabatic. The preCICE window is physical time
(seconds). Second participant: reads q at the end of the current window, integrates the slab over the window,
writes the new front-face temperature. Implicit coupling: checkpoint = full slab state at the window start
(true rollback on this side). Steady state satisfies emis*sigma*T^4 = q(T), the same fixed point as fix surf/temp.
Log: 'window iteration id q Tfront' per window/iteration."""
import argparse
import numpy as np
import precice

ap = argparse.ArgumentParser()
ap.add_argument("config"); ap.add_argument("name"); ap.add_argument("--centroids", required=True)
ap.add_argument("--L", type=float, default=0.005); ap.add_argument("--nodes", type=int, default=20)
ap.add_argument("--rho", type=float, default=280.0); ap.add_argument("--cp", type=float, default=1500.0)
ap.add_argument("--k", type=float, default=0.5); ap.add_argument("--emis", type=float, default=0.9)
ap.add_argument("--T0", type=float, default=300.0)
ap.add_argument("--heatflux", default="HeatFlux"); ap.add_argument("--temperature", default="Temperature")
ap.add_argument("--own-mesh", default="MR-Mesh"); ap.add_argument("--log", default="partner_log.txt")
a = ap.parse_args()
SB = 5.670374419e-8
alpha = a.k / (a.rho * a.cp); dx = a.L / (a.nodes - 1)
dt_sub = 0.4 * dx * dx / alpha

rows = [l.split() for l in open(a.centroids) if l.strip() and not l.startswith("#")]
sids = [int(r[0]) for r in rows]; n = len(sids)
p = precice.Participant(a.name, a.config, 0, 1)
dim = p.get_mesh_dimensions(a.own_mesh)
coords = np.array([[float(v) for v in r[1:1+dim]] for r in rows])
vids = p.set_mesh_vertices(a.own_mesh, coords)
Tslab = np.full((n, a.nodes), a.T0)
if p.requires_initial_data():
    p.write_data(a.own_mesh, a.temperature, vids, Tslab[:, 0].copy())
p.initialize()

def integrate(T, q, dt_total):
    """advance all slabs by dt_total with explicit FD; q = net flux into the front face per element"""
    nsub = int(np.ceil(dt_total / dt_sub)); h = dt_total / nsub
    r = alpha * h / (dx * dx)
    for _ in range(nsub):
        Tn = T.copy()
        Tn[:, 1:-1] = T[:, 1:-1] + r * (T[:, 2:] - 2 * T[:, 1:-1] + T[:, :-2])
        # front node: half cell energy balance with net surface flux (q_in - radiation)
        qs = q - a.emis * SB * T[:, 0] ** 4
        Tn[:, 0] = T[:, 0] + 2 * r * (T[:, 1] - T[:, 0]) + 2 * h * qs / (a.rho * a.cp * dx)
        # back node: adiabatic
        Tn[:, -1] = T[:, -1] + 2 * r * (T[:, -2] - T[:, -1])
        T = Tn
    return T

log = open(a.log, "w"); log.write("# window iteration id q Tfront\n")
window, it, ckpt = 1, 0, Tslab.copy()
while p.is_coupling_ongoing():
    if p.requires_writing_checkpoint():
        ckpt = Tslab.copy()
    dt = p.get_max_time_step_size()
    q = np.asarray(p.read_data(a.own_mesh, a.heatflux, vids, dt)).reshape(-1)
    it += 1
    Tslab = integrate(Tslab, q, dt)
    p.write_data(a.own_mesh, a.temperature, vids, Tslab[:, 0].copy())
    for s, qi, Ti in zip(sids, q, Tslab[:, 0]):
        log.write("%d %d %d %.17g %.17g\n" % (window, it, s, qi, Ti))
    p.advance(dt)
    if p.requires_reading_checkpoint():
        Tslab = ckpt.copy()
    else:
        window += 1; it = 0
p.finalize(); log.close()
print("PARTNER: finished after %d windows (substeps per window: %d)" % (window - 1, int(np.ceil(1.0 / dt_sub))), flush=True)
