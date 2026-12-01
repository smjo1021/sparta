#!/usr/bin/env python3
"""check_t3.py <run_dir> <surf_file> <nranks> [--expect-ids 1,2,...]
T3.1: every registered vertex (mesh.<rank>: vid surfid x y [z]) has the centroid of surf element surfid
      computed independently from the surf file, |rel diff| <= 1e-14 (or abs 1e-17 when the reference is 0).
T3.2: union of registered surf IDs over ranks == expected set (default 1..N, N = elements in surf file),
      no duplicates.
T3.3: the partner's view (partner_mesh.txt: vid x y [z]) has the same number of vertices and the same
      multiset of coordinates as the union of SPARTA's registrations (sorted lexicographically, 1e-12)."""
import sys, os, subprocess, argparse
ap = argparse.ArgumentParser()
ap.add_argument("run"); ap.add_argument("surf"); ap.add_argument("nranks", type=int)
ap.add_argument("--expect-ids", default=None)
a = ap.parse_args()
here = os.path.dirname(os.path.abspath(__file__))
ref = {}
out = subprocess.run([sys.executable, "-I", os.path.join(here, "..", "tools", "surf_centroids.py"), a.surf],
                     capture_output=True, text=True, check=True).stdout
for line in out.splitlines():
    s = line.split(); ref[int(s[0])] = [float(v) for v in s[1:]]
expect = set(int(v) for v in a.expect_ids.split(",")) if a.expect_ids else set(ref)
fail = 0; allids = []; sp_coords = []; worst = 0.0
for r in range(a.nranks):
    fn = os.path.join(a.run, "mesh.%d" % r)
    if not os.path.exists(fn): print("FAIL: missing", fn); fail = 1; continue
    n = 0
    for line in open(fn):
        if line.startswith("#"): continue
        s = line.split(); vid, sid = int(s[0]), int(s[1]); c = [float(v) for v in s[2:]]
        allids.append(sid); sp_coords.append(tuple(c)); n += 1
        if sid not in ref: print("FAIL: rank %d surf id %d not in surf file" % (r, sid)); fail = 1; continue
        for d, (x, y) in enumerate(zip(c, ref[sid])):
            tol = 1e-14 * abs(y) if y != 0 else 1e-17
            worst = max(worst, abs(x - y))
            if abs(x - y) > tol:
                print("FAIL T3.1: rank %d surf %d coord %d: sparta %.17g ref %.17g" % (r, sid, d, x, y)); fail = 1
    print("rank %d: %d vertices" % (r, n))
if sorted(allids) != sorted(expect):
    print("FAIL T3.2: id union mismatch: %d registered (%d unique) vs %d expected; missing %s extra %s" %
          (len(allids), len(set(allids)), len(expect), sorted(expect - set(allids))[:5], sorted(set(allids) - expect)[:5]))
    fail = 1
else:
    print("T3.2 OK: ids == expected set (%d), no duplicates" % len(expect))
print("T3.1 max |centroid diff| = %.3e" % worst)
pf = os.path.join(a.run, "partner_mesh.txt")
pc = [tuple(float(v) for v in l.split()[1:]) for l in open(pf) if not l.startswith("#")]
if len(pc) != len(sp_coords):
    print("FAIL T3.3: partner saw %d vertices, SPARTA registered %d" % (len(pc), len(sp_coords))); fail = 1
else:
    w3 = 0.0
    for x, y in zip(sorted(pc), sorted(sp_coords)):
        for u, v in zip(x, y):
            w3 = max(w3, abs(u - v))
            if abs(u - v) > 1e-12: fail = 1
    print("T3.3 %s: partner view of %d vertices matches, max |diff| = %.3e" % ("FAIL" if w3 > 1e-12 else "OK", len(pc), w3))
print("T3 RESULT:", "FAIL" if fail else "PASS")
sys.exit(fail)
