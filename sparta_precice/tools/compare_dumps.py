#!/usr/bin/env python3
"""compare_dumps.py A B [--rtol R] [--atol A] [--sort-col N]

Compare two SPARTA text dump files (grid / surf / particle, "ITEM:" format) or two
whitespace-separated numeric tables block by block. Rows are matched by the value in
--sort-col (default 0 = the id column) within each timestep block, so processor ordering
differences do not matter. Exit 0 if every numeric entry agrees within atol + rtol*|ref|,
else exit 1 and print the first mismatch (timestep, row id, column, values).
Default tolerances are 0 and 0 = bit-identity (string-exact after float parsing)."""
import sys, argparse, math

def parse_dump(path):
    blocks, cur, hdr, cols = [], None, None, None
    with open(path) as f:
        for line in f:
            if line.startswith("ITEM: TIMESTEP"):
                if cur is not None: blocks.append(cur)
                cur = {"step": None, "rows": [], "cols": None}; hdr = "step"; continue
            if line.startswith("ITEM:"):
                hdr = line.split()[1]
                if hdr in ("SURFS", "CELLS", "ATOMS", "PARTICLES"):
                    cur["cols"] = line.split()[2:]
                continue
            if cur is None: continue
            if hdr == "step" and cur["step"] is None:
                cur["step"] = int(line.split()[0]); continue
            if hdr in ("SURFS", "CELLS", "ATOMS", "PARTICLES"):
                parts = line.split()
                if parts: cur["rows"].append(parts)
    if cur is not None: blocks.append(cur)
    if not blocks:  # plain table fallback: one block, no header
        rows = [l.split() for l in open(path) if l.strip() and not l.startswith("#")]
        blocks = [{"step": None, "rows": rows, "cols": None}]
    return blocks

def tofloat(s):
    try: return float(s)
    except ValueError: return s

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("a"); ap.add_argument("b")
    ap.add_argument("--rtol", type=float, default=0.0)
    ap.add_argument("--atol", type=float, default=0.0)
    ap.add_argument("--sort-col", type=int, default=0)
    args = ap.parse_args()
    A, B = parse_dump(args.a), parse_dump(args.b)
    if len(A) != len(B):
        print(f"MISMATCH: {len(A)} blocks vs {len(B)} blocks"); sys.exit(1)
    nmax, worst = 0, 0.0
    for ba, bb in zip(A, B):
        if ba["step"] != bb["step"]:
            print(f"MISMATCH: step {ba['step']} vs {bb['step']}"); sys.exit(1)
        if ba["cols"] != bb["cols"]:
            print(f"MISMATCH at step {ba['step']}: columns {ba['cols']} vs {bb['cols']}"); sys.exit(1)
        if len(ba["rows"]) != len(bb["rows"]):
            print(f"MISMATCH at step {ba['step']}: {len(ba['rows'])} rows vs {len(bb['rows'])}"); sys.exit(1)
        key = lambda r: tofloat(r[args.sort_col])
        ra, rb = sorted(ba["rows"], key=key), sorted(bb["rows"], key=key)
        for xa, xb in zip(ra, rb):
            if len(xa) != len(xb):
                print(f"MISMATCH at step {ba['step']} row {xa[0]}: width"); sys.exit(1)
            for j, (sa, sb) in enumerate(zip(xa, xb)):
                va, vb = tofloat(sa), tofloat(sb)
                if isinstance(va, str) or isinstance(vb, str):
                    if sa != sb:
                        print(f"MISMATCH at step {ba['step']} row {xa[0]} col {j}: '{sa}' vs '{sb}'"); sys.exit(1)
                    continue
                d = abs(va - vb)
                if d > args.atol + args.rtol * abs(va) or (math.isnan(va) != math.isnan(vb)):
                    cname = ba["cols"][j] if ba["cols"] and j < len(ba["cols"]) else j
                    print(f"MISMATCH at step {ba['step']} row {xa[0]} col {cname}: {sa} vs {sb} (|d|={d:.3e})"); sys.exit(1)
                worst = max(worst, d)
            nmax += 1
    print(f"OK: {len(A)} blocks, {nmax} rows compared, max |diff| = {worst:.3e}")
    sys.exit(0)

if __name__ == "__main__":
    main()
