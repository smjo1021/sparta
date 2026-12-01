#!/usr/bin/env python3
"""Example coupling partner for SPARTA's fix precice (package PRECICE): radiative-equilibrium wall.
usage: python3 partner_radeq.py precice-config.xml MR circle.surf [twall=100] [emis=0.9]
Provides a mesh at the SPARTA surface-element centroids (read from the SPARTA surf file), reads the heat flux
SPARTA sends every window, writes the wall temperature T = (q/(emis*sigma))^0.25 (T = twall when q <= 1e-6 W/m2),
exactly the law of SPARTA's own `fix surf/temp`, so the coupled run can be checked against that native fix.
Supports initial data, implicit coupling (checkpoints) and either participant order. Needs pyprecice >= 3."""
import sys
import numpy as np
import precice

config, name, surffile = sys.argv[1], sys.argv[2], sys.argv[3]
twall = float(sys.argv[4]) if len(sys.argv) > 4 else 100.0
emis = float(sys.argv[5]) if len(sys.argv) > 5 else 0.9
SB = 5.670374419e-8
prefactor = 1.0 / (emis * SB)

# centroids straight from the surf file (Points: id x y [z]; Lines: id [type] p1 p2; Triangles: id [type] p1 p2 p3)
pts, elems, sec = {}, [], None
for line in open(surffile):
    s = line.split()
    if not s or s[0].startswith("#"): continue
    if s[0] in ("Points", "Lines", "Triangles"): sec = s[0]; continue
    if sec == "Points": pts[int(s[0])] = [float(v) for v in s[1:]]
    elif sec == "Lines": elems.append([int(v) for v in s[-2:]])
    elif sec == "Triangles": elems.append([int(v) for v in s[-3:]])
cent = np.array([[sum(pts[q][d] for q in p) / len(p) for d in range(len(pts[p[0]]))] for p in elems])

p = precice.Participant(name, config, 0, 1)
mesh = "MR-Mesh"
dim = p.get_mesh_dimensions(mesh)
vids = p.set_mesh_vertices(mesh, cent[:, :dim])
T = np.full(len(vids), twall)
if p.requires_initial_data():
    p.write_data(mesh, "Temperature", vids, T)
p.initialize()
Tckpt = T.copy()
while p.is_coupling_ongoing():
    if p.requires_writing_checkpoint(): Tckpt = T.copy()
    dt = p.get_max_time_step_size()
    q = np.asarray(p.read_data(mesh, "HeatFlux", vids, dt)).reshape(-1)
    T = np.where(q > 1.0e-6, (prefactor * np.maximum(q, 0.0)) ** 0.25, twall)
    p.write_data(mesh, "Temperature", vids, T)
    p.advance(dt)
    if p.requires_reading_checkpoint(): T = Tckpt.copy()
p.finalize()
print("partner_radeq: done", flush=True)
