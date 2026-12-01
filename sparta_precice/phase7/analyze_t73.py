#!/usr/bin/env python3
"""analyze_t73.py <implicit_run_log> <explicit_log1> ... [--last N] [--tmin 350]
Compares the implicit run with explicit seeds at the final window:
  per element: sigma from the explicit seeds (sample std), z = |T_impl - mean_expl| / sigma
  windward subset: elements whose explicit mean T > tmin (leeward elements barely heat and have tiny sigma,
  which inflates z without meaning)
  global bias test: mean over windward elements of (T_impl - mean_expl) vs its standard error
  steadiness: mean |T(last) - T(last-N)| per window for the implicit and the explicit runs."""
import sys, argparse, numpy as np
ap = argparse.ArgumentParser(); ap.add_argument("implicit"); ap.add_argument("explicit", nargs="+")
ap.add_argument("--last", type=int, default=10); ap.add_argument("--tmin", type=float, default=350.0)
a = ap.parse_args()
def series(path):
    T = {}
    for l in open(path):
        if l.startswith("#"): continue
        w, it, sid, q, t = l.split(); T.setdefault(int(sid), {})[int(w)] = float(t)   # last iteration of a window wins
    return T
imp = series(a.implicit); ex = [series(p) for p in a.explicit]
ids = sorted(imp); W = max(imp[ids[0]])
Ti = np.array([imp[i][W] for i in ids]); E = np.array([[e[i][W] for i in ids] for e in ex])
mean, sig = E.mean(axis=0), E.std(axis=0, ddof=1)
m = mean > a.tmin
z = np.abs(Ti - mean) / sig
print("final window %d; explicit seeds %d; windward elements (mean T > %g K): %d of %d" % (W, len(ex), a.tmin, m.sum(), len(ids)))
print("windward: explicit mean T %.2f K, implicit %.2f K; per-element sigma median %.2f K (min %.2f, max %.2f)" % (mean[m].mean(), Ti[m].mean(), np.median(sig[m]), sig[m].min(), sig[m].max()))
print("windward: max |dT|/sigma = %.2f; > 2 sigma: %d, > 3 sigma: %d (expected for %d normal draws: %.1f and %.2f)" % (z[m].max(), (z[m] > 2).sum(), (z[m] > 3).sum(), m.sum(), 0.0455*m.sum(), 0.0027*m.sum()))
d = (Ti - mean)[m]; se = np.sqrt((sig[m]**2 / len(ex)).mean() / m.sum() + (sig[m]**2).mean() / m.sum())   # implicit single sample + seed mean
print("windward global bias: mean(T_impl - T_expl) = %+.3f K, standard error %.3f K, ratio %.2f" % (d.mean(), se, d.mean()/se))
print("all elements: max |dT|/sigma = %.2f, > 3 sigma: %d of %d" % (z.max(), (z > 3).sum(), len(z)))
def drift(T):
    return np.mean([abs(T[i][W] - T[i][W - a.last]) / a.last for i in ids if T[i][W] > a.tmin])
print("steadiness: mean |dT/window| over the last %d windows (windward): implicit %.3f K, explicit %.3f K" % (a.last, drift(imp), np.mean([drift(e) for e in ex])))
