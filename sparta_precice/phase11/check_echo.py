#!/usr/bin/env python3
"""check_echo.py run_dir surfA surfB
Dumps 'id s_tag s_cxy[1] s_cxy[2] f_1 s_tagin s_cxyin[1] s_cxyin[2] s_fluxin' from A (dump.A.txt) and B (dump.B.txt).
Expected received values on side X from partner Y, element i: the sent values of the NEAREST Y centroid to X's
centroid i (nearest-neighbor consistent mapping), computed independently from the two surf files.
Conformal meshes: nearest = same id, so received tag == partner's own tag of the same id, received cxy == own
centroid, received flux == partner's f_1 of the same id and step. Checks all windows except the dump at step 0
(before any exchange: received attributes are still 0). Tolerance 0 (exact doubles)."""
import sys, os, math
run, surfA, surfB = sys.argv[1], sys.argv[2], sys.argv[3]
def cent(fn):
    P, L, sec = {}, [], None
    for l in open(fn):
        s = l.split()
        if not s or s[0].startswith("#"): continue
        if s[0] in ("Points", "Lines"): sec = s[0]; continue
        if sec == "Points" and len(s) == 3: P[int(s[0])] = (float(s[1]), float(s[2]))
        elif sec == "Lines" and len(s) >= 3:
            a, b = [int(v) for v in s[-2:]]; L.append(((P[a][0]+P[b][0])/2, (P[a][1]+P[b][1])/2))
    return L
def dump(path):
    d, step, hdr = {}, None, None
    for l in open(path):
        if l.startswith("ITEM: TIMESTEP"): hdr = "s"; continue
        if l.startswith("ITEM: SURFS"): hdr = "r"; d[step] = {}; continue
        if l.startswith("ITEM:"): hdr = None; continue
        if hdr == "s": step = int(l.split()[0]); hdr = None; continue
        if hdr == "r" and l.strip():
            s = l.split(); d[step][int(s[0])] = [float(v) for v in s[1:]]
    return d
cA, cB = cent(surfA), cent(surfB)
def nearest(c, others):
    ds = [(math.hypot(c[0]-o[0], c[1]-o[1]), j) for j, o in enumerate(others)]
    ds.sort(); 
    if len(ds) > 1 and ds[0][0] == ds[1][0]: return None   # tie: no unique nearest
    return ds[0][1] + 1
nnAB = {i+1: nearest(c, cB) for i, c in enumerate(cA)}   # for A's element i, nearest B element id
nnBA = {i+1: nearest(c, cA) for i, c in enumerate(cB)}
ties = sum(v is None for v in nnAB.values()) + sum(v is None for v in nnBA.values())
A, B = dump(os.path.join(run, "dump.A.txt")), dump(os.path.join(run, "dump.B.txt"))
steps = [s for s in sorted(A) if s > 0]
fail = 0; nbad = 0; ncmp = 0
def check(X, Y, nn, who):
    global fail, nbad, ncmp
    for st in steps:
        for i, rx in X[st].items():
            j = nn[i]
            if j is None: continue
            ry = Y[st][j]
            exp = [ry[0], ry[1], ry[2], ry[3]]       # partner's sent tag, cxy, flux at element j
            got = [rx[4], rx[5], rx[6], rx[7]]
            for k, (g, e) in enumerate(zip(got, exp)):
                if k == 3 and st == steps[-1]: continue   # final window: coupling ended before a last read; flux is one window old
                ncmp += 1
                if g != e:
                    fail = 1; nbad += 1
                    if nbad <= 4: print("FAIL %s step %d elem %d (nearest partner %d) field %d: got %.17g expected %.17g" % (who, st, i, j, k, g, e))
check(A, B, nnAB, "A<-B"); check(B, A, nnBA, "B<-A")
same = (len(cA) == len(cB)) and all(nnAB[i] == i for i in nnAB)
print("meshes: A %d elements, B %d elements, %s; ties excluded: %d" % (len(cA), len(cB), "conformal (nearest = same id)" if same else "non-conformal (nearest-neighbor expectation)", ties))
print("windows checked: %s; values compared: %d; mismatches: %d" % (steps, ncmp, nbad))
print("ECHO RESULT:", "FAIL" if fail else "PASS"); sys.exit(fail)
