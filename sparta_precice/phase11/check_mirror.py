#!/usr/bin/env python3
"""check_mirror.py run_dir native_dir nevery
Both participants dump 'id f_1 s_tsurf s_qin' every window with -log log.A / log.B and dumps named by SPARTA default
(both dump to dump.surf.txt -> the launcher must keep them apart: A's run uses dump.surf.txt? No: both run in the same
directory, so the input names the dump 'dump.${who}.txt'). Checks:
  1. A and B: f_1 and s_tsurf identical to the native run at every step (last block s_tsurf excluded: no final read)
  2. A.s_qin(step) == B.f_1(step) and B.s_qin(step) == A.f_1(step), by surf id, bit-identical, for every window
  3. stats rows of A and B identical to native."""
import sys, os
run, nat, nevery = sys.argv[1], sys.argv[2], int(sys.argv[3])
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
def stats(path):
    f, out = False, []
    for l in open(path):
        if l.startswith("Step"): f = True; continue
        if l.startswith("Loop time"): f = False; continue
        if f:
            s = l.split()
            if s and s[0].isdigit(): out.append(s[:1] + s[2:])
    return out
N = dump(os.path.join(nat, "dump.surf.txt")); A = dump(os.path.join(run, "dump.A.txt")); B = dump(os.path.join(run, "dump.B.txt"))
steps = sorted(N); fail = 0; n1 = n2 = 0
for who, D in (("A", A), ("B", B)):
    for st in steps:
        last = (st == steps[-1])
        for sid, rn in N[st].items():
            rd = D[st][sid]
            if rd[0] != rn[0]: fail = 1; print("FAIL1 %s step %d surf %d f_1 %r vs native %r" % (who, st, sid, rd[0], rn[0])) if n1 < 3 else None; n1 += 1
            if not last and rd[1] != rn[1]: fail = 1; print("FAIL1 %s step %d surf %d tsurf %r vs native %r" % (who, st, sid, rd[1], rn[1])) if n1 < 3 else None; n1 += 1
for st in steps[:-1]:   # final window: coupling ended before a last read (same rule as check 1)
    for sid in A[st]:
        if A[st][sid][2] != B[st][sid][0] or B[st][sid][2] != A[st][sid][0]:
            fail = 1; n2 += 1
            if n2 <= 3: print("FAIL2 step %d surf %d: A.qin %r B.f_1 %r | B.qin %r A.f_1 %r" % (st, sid, A[st][sid][2], B[st][sid][0], B[st][sid][2], A[st][sid][0]))
print("check 1 (vs native f_1 and tsurf): %s; check 2 (received == partner sent, %d windows x %d elements, both directions): %s"
      % ("identical" if n1 == 0 else "%d mismatches" % n1, len(steps) - 1, len(N[steps[0]]), "identical" if n2 == 0 else "%d mismatches" % n2))
sn = stats(os.path.join(nat, "log.native")); sa = stats(os.path.join(run, "log.A")); sb = stats(os.path.join(run, "log.B"))
ok3 = (sa == sn) and (sb == sn)
print("check 3 (stats rows A, B vs native, %d rows): %s" % (len(sn), "identical" if ok3 else "DIFFER"))
if not ok3: fail = 1
print("MIRROR RESULT:", "FAIL" if fail else "PASS"); sys.exit(fail)
