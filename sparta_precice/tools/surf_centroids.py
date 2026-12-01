#!/usr/bin/env python3
"""surf_centroids.py file.surf [--dim 2|3]
Independent computation of SPARTA surf element centroids straight from the surf data file
(Points section: id x y [z]; Lines: id [type] p1 p2; Triangles: id [type] p1 p2 p3).
Prints one line per element: id x y [z] with 17 significant digits.
Line element centroid = midpoint; triangle centroid = mean of the 3 corners."""
import sys
path = sys.argv[1]
pts, elems, section = {}, [], None
with open(path) as f:
    for line in f:
        s = line.split()
        if not s or s[0].startswith("#"): continue
        if s[0] in ("Points", "Lines", "Triangles"): section = s[0]; continue
        if section is None: continue   # header counts
        if section == "Points":
            pts[int(s[0])] = [float(v) for v in s[1:]]
        elif section == "Lines":
            ids = [int(v) for v in s]; eid = ids[0]; p = ids[-2:]
            elems.append((eid, p))
        elif section == "Triangles":
            ids = [int(v) for v in s]; eid = ids[0]; p = ids[-3:]
            elems.append((eid, p))
for eid, p in elems:
    n = len(p); dim = len(pts[p[0]])
    c = [sum(pts[q][d] for q in p)/n for d in range(dim)]
    print(eid, " ".join("%.17g" % v for v in c))
