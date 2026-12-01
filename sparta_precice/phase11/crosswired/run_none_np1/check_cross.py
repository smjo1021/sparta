#!/usr/bin/env python3
"""check_cross.py run_dir [--exact]: per dump step (= per iteration), A.s_qin == B.f_1 and B.s_qin == A.f_1 by surf id
(exact; meaningful only WITHOUT acceleration, which relaxes the received data by design), excluding the final step.
Also prints the iteration log and the final wall temperatures of both sides (they must differ: different flows)."""
import sys, os
run = sys.argv[1]; exact = "--exact" in sys.argv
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
A, B = dump(os.path.join(run, "dump.A.txt")), dump(os.path.join(run, "dump.B.txt"))
steps = sorted(A); bad = 0; n = 0
for st in steps[:-1]:
    if st == 0: continue
    for sid in A[st]:
        n += 2
        if A[st][sid][2] != B[st][sid][0]: bad += 1
        if B[st][sid][2] != A[st][sid][0]: bad += 1
print("received == partner sent (%d steps x 50 elements x 2 directions = %d values): %d mismatches%s" % (len(steps) - 2, n, bad, "" if exact else " (acceleration active: relaxed values expected to differ)"))
last = steps[-1]
TA = [A[last][i][1] for i in sorted(A[last])]; TB = [B[last][i][1] for i in sorted(B[last])]
qA = [A[last][i][0] for i in sorted(A[last])]; qB = [B[last][i][0] for i in sorted(B[last])]
print("final step %d: mean wall T A %.1f K (from B's flux), B %.1f K (from A's flux); mean own flux A %.0f, B %.0f W/m2" % (last, sum(TA)/len(TA), sum(TB)/len(TB), sum(qA)/len(qA), sum(qB)/len(qB)))
for who in ("SPARTA-A", "SPARTA-B"):
    f = os.path.join(run, "precice-%s-iterations.log" % who)
    if os.path.exists(f):
        rows = [l.split() for l in open(f)][1:]
        print("%s iterations per window: %s (converged: %s)" % (who, " ".join(r[2] for r in rows), " ".join(r[3] for r in rows)))
sys.exit(1 if (exact and bad) else 0)
