#!/usr/bin/env python3
"""check_t4.py run_dir surf_file nevery --dim 2|3 [--dump dump.surf.txt] [--partner partner.txt]
T4.1: every (window w, vertex) value recorded by the partner equals the SPARTA dump row of the surf element whose
      centroid is at that vertex, at step w*nevery, column by column, bit-identical (string of %.17g equal after
      float()).  Columns: HeatFlux=f_1[1], Pressure=f_1[2], Shear=f_1[3..3+dim-1], MassFlux=f_1[3+dim], HeatFlow=f_2.
T4.2: sum over elements of HeatFlux*area (partner values, areas from the surf file) == SPARTA's c_qsum (sum of the
      norm-flow etot = flux*area done inside SPARTA) printed in the stats line of that step, rel 1e-12; and also
      == sum of partner HeatFlow values.
"""
import sys, os, argparse, math
ap = argparse.ArgumentParser()
ap.add_argument("run"); ap.add_argument("surf"); ap.add_argument("nevery", type=int)
ap.add_argument("--dim", type=int, required=True)
ap.add_argument("--dump", default="dump.surf.txt"); ap.add_argument("--partner", default="partner.txt")
ap.add_argument("--log", default="log.sparta")
a = ap.parse_args(); dim = a.dim
# --- surf file: centroids and areas, independent of SPARTA
pts, elems, sec = {}, [], None
for line in open(a.surf):
    s = line.split()
    if not s or s[0].startswith("#"): continue
    if s[0] in ("Points", "Lines", "Triangles"): sec = s[0]; continue
    if sec == "Points": pts[int(s[0])] = [float(v) for v in s[1:]]
    elif sec == "Lines": elems.append((int(s[0]), [int(v) for v in s[-2:]]))
    elif sec == "Triangles": elems.append((int(s[0]), [int(v) for v in s[-3:]]))
cent, area = {}, {}
for eid, p in elems:
    P = [pts[q] for q in p]
    cent[eid] = tuple(sum(P[k][d] for k in range(len(P)))/len(P) for d in range(dim))
    if len(P) == 2:
        area[eid] = math.hypot(P[1][0]-P[0][0], P[1][1]-P[0][1])
    else:
        u = [P[1][d]-P[0][d] for d in range(3)]; v = [P[2][d]-P[0][d] for d in range(3)]
        cx = (u[1]*v[2]-u[2]*v[1], u[2]*v[0]-u[0]*v[2], u[0]*v[1]-u[1]*v[0])
        area[eid] = 0.5*math.sqrt(sum(c*c for c in cx))
key = lambda c: tuple(round(x, 12) for x in c)
cent2id = {key(c): eid for eid, c in cent.items()}
assert len(cent2id) == len(cent), "centroids not unique at 1e-12"
# --- SPARTA dump: step -> {id: [values]}
dump, step, cols = {}, None, None
hdr = None
for line in open(os.path.join(a.run, a.dump)):
    if line.startswith("ITEM: TIMESTEP"): hdr = "step"; continue
    if line.startswith("ITEM: SURFS"): cols = line.split()[2:]; hdr = "surfs"; dump[step] = {}; continue
    if line.startswith("ITEM:"): hdr = None; continue
    if hdr == "step": step = int(line.split()[0]); continue
    if hdr == "surfs":
        s = line.split(); dump[step][int(s[0])] = [float(v) for v in s[1:]]
# --- stats: step -> c_qsum (last column)
qsum = {}
f = False
for line in open(os.path.join(a.run, a.log)):
    if line.startswith("Step"): f = True; names = line.split(); continue
    if line.startswith("Loop time"): f = False; continue
    if f and line.strip():
        s = line.split()
        if s[0].isdigit(): qsum[int(s[0])] = float(s[names.index("c_qsum")])
# --- partner records
fail = 0; nrows = 0; windows = {}
for line in open(os.path.join(a.run, a.partner)):
    if line.startswith("#"): continue
    s = line.split(); w = int(s[0]); c = tuple(float(v) for v in s[1:1+dim]); vals = [float(v) for v in s[1+dim:]]
    windows.setdefault(w, []).append((c, vals))
nval = 1 + 1 + dim + 1 + 1   # HeatFlux Pressure Shear(dim) MassFlux HeatFlow
for w in sorted(windows):
    st = w * a.nevery
    if st not in dump: print("FAIL T4.1: window %d -> step %d not in dump (steps %s)" % (w, st, sorted(dump))); fail = 1; continue
    rows = windows[w]
    if len(rows) != len(dump[st]): print("FAIL T4.1: window %d: %d partner rows vs %d dump rows" % (w, len(rows), len(dump[st]))); fail = 1
    sq = 0.0; sflow = 0.0; nbad = 0
    for c, vals in rows:
        eid = cent2id.get(key(c))
        if eid is None: print("FAIL T4.1: window %d: no surf element at %s" % (w, c)); fail = 1; continue
        ref = dump[st][eid]     # f_1[1..NF] then f_2
        if len(vals) != nval or len(ref) != nval:
            print("FAIL T4.1: value count %d vs %d" % (len(vals), len(ref))); fail = 1; break
        for j, (x, y) in enumerate(zip(vals, ref)):
            if x != y:
                nbad += 1
                if nbad <= 3: print("FAIL T4.1: window %d step %d surf %d col %d: partner %.17g dump %.17g" % (w, st, eid, j, x, y))
        sq += vals[0] * area[eid]; sflow += vals[-1]
        nrows += 1
    if nbad: fail = 1
    q = qsum.get(st)
    rel = abs(sq - q) / abs(q) if q else float("nan")
    rel2 = abs(sflow - q) / abs(q) if q else float("nan")
    ok = (rel <= 1e-12) and (rel2 <= 1e-12)
    if not ok: fail = 1
    print("window %d step %d: %d rows bit-identical=%s | T4.2 sum(HeatFlux*area)=%.12e sum(HeatFlow)=%.12e c_qsum=%.12e rel=%.1e/%.1e %s"
          % (w, st, len(rows), nbad == 0, sq, sflow, q if q is not None else float("nan"), rel, rel2, "OK" if ok else "FAIL"))
print("T4 RESULT:", "FAIL" if fail else "PASS", "(%d rows compared)" % nrows)
sys.exit(fail)
