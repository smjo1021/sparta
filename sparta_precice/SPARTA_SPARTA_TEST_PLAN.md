# Phase 11 plan — SPARTA coupled to SPARTA through preCICE

Date: 2026-12-01. Status: DONE 2026-12-01 — pre-test, Test A (1 and 4 ranks each) and Test B1–B4 all PASS; Test C run as an informative case (machinery and exact transfer confirmed; never converges at 0.15 on noisy fluxes in a parallel scheme). See work/PHASE11_LOG.md for results and the four findings (15-digit variable strings, abs() guard, fix-ID collision, half-circle geometry). Purpose: verify, with no external partner code, that
`fix precice` sends and receives the correct data in BOTH directions, with BOTH participants parallel, and
with the real SPARTA physics on both sides. Builds on the verified gates T0–T10 (see `work/PHASE*_LOG.md`).

Scope reminder: the adapter is a SURFACE coupling (one preCICE vertex per explicit surface element at its
centroid; per-surf data only). Volume coupling is out of scope (plan §3.2); see §6 below.

## 0. What a SPARTA–SPARTA test adds that the earlier gates did not

| Already verified (T3–T9) | New in Phase 11 |
|---|---|
| one SPARTA participant (1–4 ranks) + one SERIAL partner | two parallel participants, possibly with different rank counts |
| partner side done in Python/C++ | both sides are `fix precice` instances of the same binary, different participant names |
| mappings on the serial partner side | read-consistent mappings on BOTH sides (the only mapping type parallel participants may own) |
| serial-explicit / serial-implicit | parallel-explicit (both compute a window concurrently) |
| one direction verified per gate | both directions in the same run, by element identity and by value |

## 1. Test A — "mirror twins" known-answer test (the strongest)

Idea: two identical SPARTA runs (same input, same seed, same rank count) are deterministic twins (T1.2).
Couple them so that each sets its own wall temperature from the OTHER's heat flux, applying the exact
`fix surf/temp` law in pure SPARTA input. Because the twins' fluxes are identical, each run must reproduce the
single native `fix surf/temp` run bit for bit — and so must the other.

Input (both participants, `in.mirror`, participant name and mesh name passed with `-var who A|B`):
```
compute   1 surf all all etot
fix       1 ave/surf all 1 250 250 c_1[1] ave one
custom    surf create tsurf float 0
variable  t0 equal 100
custom    surf set tsurf v_t0 all NULL                  # initial wall temperature, as fix surf/temp init()
fix       2 precice all 250 precice-config.xml SPARTA-${who} Mesh-${who} write HeatFlux f_1 read HeatFlux_in s_qin initread no
variable  pref equal 1.0/(0.9*5.670374419e-8)
variable  tlaw surf (s_qin>1e-6)*(s_qin*v_pref)^0.25+(s_qin<=1e-6)*100   # fix_surf_temp.cpp:247-248
fix       3 custom 250 surf set tsurf v_tlaw all NULL   # defined AFTER fix 2: runs after the read, same step
surf_collide 1 diffuse s_tsurf 1.0
dump      ds surf all 250 dump.surf.txt id f_1 s_tsurf s_qin
dump_modify ds format float %.17g
run       100000
```
Facts this relies on (verified 2026-12-01 in the source/doc): surf-style variables support `^`, `>`, `<=`,
`*`, `+` (doc/variable.txt:49-50); `custom set` takes equal- or surf-style variables (doc/custom.txt:26);
end-of-step fixes run in definition order (modify.cpp:164-166), so `fix custom` sees the freshly received
`s_qin`. `s_qin*v_pref` reproduces the C++ `prefactor*qw` (commutative multiply, same `pow`).

XML: `parallel-explicit`, fixed `time-window-size`, 8 windows; data `HeatFlux` (A→B, exchanged on Mesh-A) and
`HeatFlux_in` is just the same datum received under B's read name — simplest: two data `HeatFluxA`, `HeatFluxB`,
A writes HeatFluxA on Mesh-A and reads HeatFluxB; B writes HeatFluxB on Mesh-B and reads HeatFluxA; each
participant `receive-mesh` the other's mesh with a `direction="read" nearest-neighbor consistent` mapping.
Timing: parallel-explicit → after `advance(k)` each side holds the other's window-k flux; `fix custom` turns it
into T at the end of step 250k, used from step 250k+1 — exactly the native lag (native: T(q_k) applied at the
end of step 250k). Window 1 uses T = 100 on both sides (`initread no`, `custom set`).

Gate T11.1 (pass criterion, tolerance 0): for A and for B, `dump.surf.txt` columns `f_1` and `s_tsurf` and all
numeric stats rows identical to the native `examples/adjust_temp` run with the same rank count (Phase-6
`run_native_np{1,4}`), except `s_tsurf` of the last block (coupling ended, no final read; same rule as T5/T6).
Additionally `s_qin` of A at step 250k == `f_1` of B at step 250k (and vice versa): the received flux is the
partner's sent flux, element by element. Run at 1 rank each and at 4 ranks each.

What a failure would mean: a one-window offset → T11.1 breaks at step 500 (timing of parallel-explicit reads);
any mapping or ownership error → breaks everywhere; a `pow`/rounding difference in the variable → last-digit
differences in `s_tsurf` only (then compare at 1e-13 and record).

## 2. Test B — echo test: element identity, both directions, unequal rank counts, non-conformal meshes

Idea: send KNOWN patterns, not physics, so every received value has a computable expected value.

- Pattern files (the `custom … file` format, T5): `tagA = 1000 + id`, `tagB = 2000 + id`, plus a 2-column
  array `cxy = (x_centroid, y_centroid)` written by `tools/surf_centroids.py` — tests scalar AND vector transfer
  and lets the receiver's value be checked against geometry.
- A: circle, 50 lines, 4 ranks; B: (B1) the same circle, 2 ranks; (B2) a refined circle, 100 lines, 2 ranks
  (`tools/surf_create.py` or a resampled `.surf`).
- Each writes `TagX` (scalar) and `Cxy` (vector) and its real fluxes; each reads the other's into custom
  attributes; both dump every 250 steps for 4 windows.

Gate T11.2 (conformal, B1): per element (matched by surf ID), B's received `tagA` == 1000 + id, A's received
`tagB` == 2000 + id, received `Cxy` == own centroid (NN on identical centroids is the identity), received flux
== the partner's dumped `f_1` of the same window, all bit-identical; both directions; at every window.
Gate T11.3 (non-conformal, B2): received values == the value of the NEAREST partner centroid, where "nearest" is
computed independently in Python from the two centroid lists (ties must not exist: check); vector `Cxy`
received by B == the centroid of the nearest A element. This checks preCICE's read-consistent NN mapping with
both participants parallel, which no earlier gate covered.
Gate T11.4 (ownership/partition sanity): both participants with `meshfile`; union of IDs = 1..N on each side
(as T3.2); run A with 4 ranks and B with 3 ranks (odd split) and with 1 rank.

## 3. Test C — physics plausibility (optional, statistical)

Two different bodies: A = circle flow at 2634 m/s, B = the SAME body in a different free stream (e.g. half the
velocity). Each uses the other's flux for its wall: a deliberately asymmetric "cross-wired" case with no known
answer, used only to show the coupling runs to the end with unequal fluxes, implicit scheme too (parallel-implicit,
fixed window, acceleration on one data set). Pass = both run to the configured windows, iteration logs sane,
received flux equals partner's sent flux (bit-identical, as in T11.2). Keep out of the gate list; informative.

## 4. Infrastructure

- One launcher: two `mpirun` jobs in one directory, both under `perl -e 'alarm …'`; no kill-by-name while any
  other coupled job runs (PHASE7 lesson). Participant names from `-var who`.
- Configs validated for both participants with `precice-config-validate`.
- Checker `phase11/check_t11.py`: by-ID matching of two dumps (reuse `tools/compare_dumps.py` logic), NN
  expected values from centroid lists (reuse `tools/surf_centroids.py`).
- Native references: `phase6/cases/circle/run_native_np{1,4}` already exist (17-digit formats).

## 5. Risks / things to verify first (not assumed)

1. parallel-explicit read semantics after `advance` (window-k data at relative time dt): T11.1 decides.
2. Two multi-rank participants with sockets: preCICE spawns one socket per rank pair; T11.4 covers 4×3.
3. `custom surf set` with a surf-style variable referencing `s_qin` inside `fix custom`: verify once with a
   dump that the law reproduces `fix surf/temp` on a SINGLE run (no coupling: compute T from own `f_1`) —
   that is the pre-test of T11.1 and isolates the variable arithmetic from the coupling.
4. Non-conformal NN ties on a symmetric circle (two equally near partner centroids): choose the refined mesh
   so centroids are never equidistant, or exclude tied elements from the check.

## 6. Volume coupling, if ever wanted (NOT part of this plan)

Would be a second fix style (`fix precice/grid`): one vertex per owned grid cell (centre), sources from
`compute grid`/`fix ave/grid`/custom per-grid attributes, sinks into custom per-grid attributes (usable by
`fix field/grid`-type consumers); preCICE side: volume meshes or just-in-time mapping. The data bus and checks
of this plan (identity patterns, by-ID dumps, NN expectation) transfer unchanged.
