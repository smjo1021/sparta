#!/usr/bin/env python3
"""analyze_t74.py partner_log.txt [--qmin 1000]: re-sampling statistics of the DSMC flux at fixed wall temperature.
Elements with mean flux below qmin (leeward, few hits) are excluded from relative statistics."""
import sys, numpy as np
path = sys.argv[1]; qmin = float(sys.argv[2]) if len(sys.argv) > 2 else 1000.0
rows = [l.split() for l in open(path) if not l.startswith("#")]
w = np.array([int(r[0]) for r in rows]); it = np.array([int(r[1]) for r in rows]); sid = np.array([int(r[2]) for r in rows]); q = np.array([float(r[3]) for r in rows])
ids = sorted(set(sid)); nw, ni = w.max(), it.max()
Q = np.zeros((nw, ni, len(ids)))
for a, b, c, d in zip(w, it, sid, q): Q[a-1, b-1, ids.index(c)] = d
m = Q.mean(axis=(0, 1)) > qmin
print("T7.4: %d windows x %d iterations x %d elements; %d windward elements with mean flux > %g W/m2 used" % (nw, ni, len(ids), m.sum(), qmin))
Qm = Q[:, :, m]
rel_within = (Qm.std(axis=1, ddof=1) / Qm.mean(axis=1)).mean(axis=0)
print("relative flux noise between successive iterations at identical T: median %.3f, min %.3f, max %.3f" % (np.median(rel_within), rel_within.min(), rel_within.max()))
res = Qm - Qm.mean(axis=1, keepdims=True)
r1 = np.nanmean([np.corrcoef(res[a, :-1, k], res[a, 1:, k])[0, 1] for a in range(nw) for k in range(Qm.shape[2])])
print("lag-1 correlation of successive re-samples: %.3f (0 = independent)" % r1)
wm = Qm.mean(axis=1)
ratio = wm.std(axis=0, ddof=1) / (Qm.std(axis=1, ddof=1).mean(axis=0) / np.sqrt(ni))
print("std of window means / (within-window std / sqrt(%d)): median %.2f (1 = window-to-window differences are pure noise)" % (ni, np.median(ratio)))
print("mean of %d re-samples vs a single sample: relative noise reduced from %.3f to %.3f (expected /sqrt(%d) = %.3f)" % (ni, np.median(rel_within), np.median(rel_within)/np.sqrt(ni), ni, np.median(rel_within)/np.sqrt(ni)))
Tm = np.where(Qm > 1e-6, (Qm / (0.9 * 5.670374419e-8)) ** 0.25, 100.0)
dT = Tm[:, 1:, :] - Tm[:, :-1, :]
rr = np.sqrt((dT ** 2).sum(axis=2)) / np.sqrt((Tm[:, 1:, :] ** 2).sum(axis=2))
print("predicted preCICE relative residual floor for T = law(q) between re-samples (L2 over windward elements): median %.3f, range %.3f-%.3f" % (np.median(rr), rr.min(), rr.max()))
