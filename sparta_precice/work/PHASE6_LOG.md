# Phase 6 log — closed loop: reproduce `fix surf/temp` through preCICE

Date: 2026-11-27. Gate T6: PASSED (T6.1–T6.4; T6.5 not run, see below). Plan §4 Phase 6. Artifacts `../phase6/`.

This is the central "is preCICE + SPARTA working properly" test of the plan: SPARTA's native flux→temperature
feedback (`fix surf/temp`, radiative equilibrium) is replaced by the adapter plus an external partner that applies
the identical law, and the coupled simulation must reproduce the native one bit for bit.

## Setup

- Native twin = the shipped `examples/adjust_temp/in.{circle,sphere}.adjust` (via the Phase-1 copies with the
  `dump surf id f_1 s_temperature` line) plus 17-digit `dump_modify`/`stats_modify` formats:
  `compute 1 surf all all etot` → `fix 1 ave/surf all 1 250 250 … ave one` → `fix 2 surf/temp all 250 f_1 100 0.9 temperature`
  → `surf_collide 1 diffuse s_temperature 1.0`; `fix adapt` refines/coarsens the grid every 250 steps; 2000 steps.
- Coupled twin = the SAME input with the `fix 2 surf/temp …` line replaced IN PLACE (same fix order) by
  `fix 2 precice all 250 precice-config.xml SPARTA SPARTA-Mesh write HeatFlux f_1 read Temperature s_temperature readmin s_temperature 1.0`
  and `run 100000` (the 8-window coupling stops it at step 2000). `diff` of the two inputs = those 2 lines.
- Partner `partners/partner_radeq.py` (first participant, serial-explicit, conformal MR-Mesh, NN consistent read and
  write mappings): per window reads the flux at relative time 0 (zeros before the first exchange), applies
  `T = pow(q/(0.9·5.670374419e-8), 0.25) if q > 1e-6 else 100` (the `fix_surf_temp.cpp` law and constants, Python's
  `**` calls libm `pow` like the C++), writes T, advances. Configs `phase6/config/precice-config-radeq{2,3}d.xml` validate.
- Checker: `phase5/check_t5.py --attr-cols 2` (every dump value at every step except `s_temperature` in the last
  block, where the native fix applies T(q_8) at the end of step 2000 while the coupling has ended; no step follows),
  plus all numeric stats rows (Np, Natt, Ncoll, Nscoll, Ngrid, Maxlevel).

## Results (`phase6/t6_matrix.log`, first run in `phase6/cases/circle/run_*_np1`)

| gate | case | ranks | particles | dump values compared | stats rows | result |
|---|---|---|---|---|---|---|
| T6.1 | circle 2D, 50 lines, adaptation on | 1 | 25 144 | 850 | 9 | identical |
| T6.2 | circle | 4 | 25 113 | 850 | 9 | identical |
| T6.3 | sphere 3D, 300 tris, adaptation on | 1 | 28 975 | 5100 | 9 | identical |
| T6.3 | sphere | 4 | 28 825 | 5100 | 9 | identical |
| T6.4 | grid adaptation (`fix adapt 250 … refine coarsen …`) is active in all four runs above (Ngrid/Maxlevel columns identical) | | | | | covered |

- Every run: SPARTA exit 0, partner exit 0, 8 windows, run stopped at 2000 by the coupling.
- The partner log (`partner_log.txt`, `window id q T`) shows window 1: q = 0 → T = 100 for all elements (the
  `fix surf/temp` init value), window 2: T(q_1) etc.; e.g. circle np1 surf 1: q_1 = 19581.843431341007 → T_2 =
  787.04548511887458, which is exactly the native `s_temperature` at step 250 in the dump.
- Python `**0.25` and C++ `pow(…,0.25)` agreed to the last bit in all 1750+ temperature values compared; the plan's
  fallback (a C++ partner) was not needed.
- T6.5 (Python-driver fallback cross-check via the SPARTA library) NOT RUN: it needs a shared-library SPARTA build and
  adds no information once the coupled path is bit-identical to a native SPARTA feature. Recorded as not done.

## What this establishes

- Mesh, write path, read path, window timing and the custom-attribute update path are consistent end to end: for a
  partner that computes exactly what SPARTA would compute internally, the DSMC particle statistics are identical.
- The adapter therefore introduces no numerical change of its own; any difference seen with the real MR solver will
  come from the MR physics or from the coupling scheme choices (Phase 7), not from the data plumbing.
