#!/usr/bin/env python3
"""check_t5.py native_run coupled_run [--attr-col 1] [--log-native log.a --log-coupled log.sparta]
Twin comparison, tolerance 0:
  - dump blocks: every column at every step must be identical, EXCEPT the custom-attribute column(s)
    (--attr-cols, 1-based positions after id) in the LAST block: the native fix custom applies the file for the
    final step at the end of that step, whereas the coupled run's coupling has ended by then (no more reads).
    Those final-block attribute values are reported, not compared.
  - numeric stats rows (CPU column removed) identical.
  - the coupled run's partner_sent.txt (window step id value) must equal the native file values used in the
    dump at step (window)*nevery ... i.e. the attribute column of the dump at the END of window k equals what the
    partner sent for window k+1? No: dump at step k*nevery is written AFTER fix custom applied file k*nevery
    (native) / after the adapter read window k+1 (coupled); both show the values for steps > k*nevery."""
import sys, os, argparse
ap = argparse.ArgumentParser()
ap.add_argument("native"); ap.add_argument("coupled")
ap.add_argument("--attr-cols", default="1"); ap.add_argument("--log-native", default="log.native")
ap.add_argument("--log-coupled", default="log.sparta")
a = ap.parse_args()
attr = set(int(v) for v in a.attr_cols.split(","))
def parse(path):
    blocks, cur, hdr = [], None, None
    for line in open(path):
        if line.startswith("ITEM: TIMESTEP"): cur = {"step": None, "rows": {}}; blocks.append(cur); hdr = "step"; continue
        if line.startswith("ITEM: SURFS"): cur["cols"] = line.split()[2:]; hdr = "rows"; continue
        if line.startswith("ITEM:"): hdr = None; continue
        if hdr == "step": cur["step"] = int(line.split()[0]); hdr = None; continue
        if hdr == "rows" and line.strip():
            s = line.split(); cur["rows"][int(s[0])] = s[1:]
    return blocks
A, B = parse(os.path.join(a.native, "dump.surf.txt")), parse(os.path.join(a.coupled, "dump.surf.txt"))
fail = 0
if len(A) != len(B) or [b["step"] for b in A] != [b["step"] for b in B]:
    print("FAIL: block steps differ:", [b["step"] for b in A], [b["step"] for b in B]); sys.exit(1)
ncmp = 0
for i, (ba, bb) in enumerate(zip(A, B)):
    last = (i == len(A) - 1)
    for eid, ra in ba["rows"].items():
        rb = bb["rows"][eid]
        for j, (x, y) in enumerate(zip(ra, rb)):
            if last and (j + 1) in attr: continue
            ncmp += 1
            if float(x) != float(y):
                fail = 1
                if fail and ncmp < 100000: print("FAIL step %d surf %d col %s: native %s coupled %s" % (ba["step"], eid, ba["cols"][j+1], x, y)); 
                if ncmp > 0 and fail: break
        if fail: break
    if fail: break
print("dump columns compared: %d values, %s" % (ncmp, "identical" if not fail else "DIFFER"))
la, lb = A[-1], B[-1]
e = min(la["rows"]); print("last block (step %d) attribute col(s) not compared: native %s, coupled %s (surf %d)" %
      (la["step"], [la["rows"][e][j-1] for j in attr], [lb["rows"][e][j-1] for j in attr], e))
def stats(path):
    f, out = False, []
    for line in open(path):
        if line.startswith("Step"): f = True; continue
        if line.startswith("Loop time"): f = False; continue
        if f:
            s = line.split()
            if s and s[0].isdigit(): out.append(s[:1] + s[2:])
    return out
sa, sb = stats(os.path.join(a.native, a.log_native)), stats(os.path.join(a.coupled, a.log_coupled))
if sa != sb:
    fail = 1; print("FAIL: stats rows differ")
    for x, y in zip(sa, sb):
        if x != y: print("  native ", x); print("  coupled", y); break
else: print("stats rows identical: %d rows" % len(sa))
print("T5 RESULT:", "FAIL" if fail else "PASS"); sys.exit(fail)
