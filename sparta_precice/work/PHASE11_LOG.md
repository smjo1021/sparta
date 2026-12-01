# Phase 11 log — SPARTA coupled to SPARTA through preCICE

Date: 2026-12-01. Gate T11: PASSED (pre-test, Test A, Test B1–B4). Plan: `../SPARTA_SPARTA_TEST_PLAN.md`.
Tree and binary: `git/dsmc/sparta` (branch `precice-adapter`, commit dcb10c20 = upstream dc8edf99 + the package),
built fresh into `git/dsmc/sparta/build_mpi_precice` (ignored by `/build*` in .gitignore; PKG_PRECICE, testing,
Homebrew C and C++ compilers and mpiexec passed explicitly, `SPARTA_SPA_ARGS` pointing at the venv Python).
Note: this base differs from e071055f in 310 source files; the native references used below were therefore
regenerated with THIS binary (`phase11/pretest/run_native_np{1,4}`), not taken from the earlier baseline.

## Pre-test — the `fix surf/temp` law as a surf-style variable, uncoupled: PASS (after two real findings)

Single run, `fix surf/temp` replaced by `custom surf create tsurf` + `custom surf set tsurf v_t0` (100 K) +
`variable tlaw surf (f_1>1e-6)*(abs(f_1)*(1.0/(0.9*5.670374419e-8)))^0.25+(f_1<=1e-6)*100` + `fix custom 250 surf set tsurf v_tlaw`.
Result: 900 dump values and 9 stats rows identical to the native `fix surf/temp` run, at 1 and 4 ranks.
Findings on the way (both would have broken Test A without being coupling faults):
1. A `v_name` reference to an EQUAL-style variable inside another variable is passed as a `%.15g` string
   (`variable.cpp:768`), so `v_pref` lost its last bits and the law differed by ~4 ulp (787.04548511887504 vs
   …458), which was enough to change the particle statistics. Writing the constant inline lets the parser collapse
   it in full double precision; the surf-style `^` is a plain `pow()` (`variable.cpp:2414,2555,3004`).
2. Leeward elements can have a negative net flux; `(negative)^0.25` is NaN and `0*NaN` is NaN, whereas the C++
   branch never evaluates the pow. `abs()` inside the power keeps the positive branch bit-identical and removes it.

## Test A — mirror twins (two identical SPARTAs, parallel-explicit, each wall set from the OTHER's flux): PASS

`phase11/mirror/`: `in.mirror` (`-var who A|B`, participant `SPARTA-${who}`, mesh `Mesh-${who}`, `write HeatFlux${who} f_1`,
`read HeatFlux${other} s_qin initread no`, law on `s_qin`, `fix tl custom` — the ID `3` collided with the input's
`fix 3 ave/grid`), `precice-config.xml` (parallel-explicit, 8 windows, each side receives the other's mesh with a
read-consistent nearest-neighbor mapping), `run_mirror.sh` (two mpirun jobs in one directory), `check_mirror.py`.
- 1 rank each and 4 ranks each: A and B both reproduce the native `fix surf/temp` run of the same rank count:
  f_1 at every step and tsurf at every step but the last identical, all 9 stats rows identical; and for every
  window but the last, the flux each side received equals the flux the other side dumped as sent, element by element,
  both directions (8 windows × 50 elements × 2).
- Final-window rule as in T5/T6/T7: after the last `advance` no read happens, so the received flux is one window old
  there (and the native fix still applies T at the end of step 2000); excluded by the checker, no step follows.
- Establishes: with `parallel-explicit`, the read after `advance(k)` returns the partner's window-k data, so both
  sides carry the native one-window lag; two parallel participants with mappings on both sides work; the whole
  loop is exact with SPARTA physics on both ends and no external code.

## Test B — echo of known patterns, both directions: PASS (B1–B4)

`phase11/echo/`: `in.echo` (constant 300 K wall; each side sends `Tag` = 1000/2000 + id, `Cxy` = its own centroid as
a 2-vector, and its flux; reads the other's into `s_tagin`, `s_cxyin` (2-column array created by the fix), `s_fluxin`),
`precice-config.xml` (parallel-explicit, 4 windows, 6 exchanges), `run_echo.sh`, `check_echo.py` (expected value =
the sent value of the NEAREST partner centroid, computed independently from the two surf files; ties excluded).

| case | A | B | values compared | mismatches |
|---|---|---|---|---|
| B1 conformal | 50 lines, 4 ranks | 50 lines, 2 ranks | 1500 | 0 |
| B2 non-conformal | 50 lines, 4 ranks | 100 lines (refined arc), 2 ranks | 2250 | 0 |
| B3 conformal, odd split | 4 ranks | 3 ranks | 1500 | 0 |
| B4 both serial | 1 rank | 1 rank | 1500 | 0 |

- B2: every received value on both sides equals the value at the nearest partner element computed independently
  (0 ties thanks to irregular spacing), i.e. preCICE's read-consistent nearest-neighbor mapping with BOTH
  participants parallel does exactly what the plan assumed. Id coverage (meshfiles): 50 unique A ids, 100 unique B ids.
- Flux in the final window excluded (same rule); tags and centroids are constant and matched in all 4 windows.
- First B2 attempt failed at `read_surf` ("56 surface points are not inside simulation box"): the circle is a HALF
  circle on the reflecting y = 0 plane and my bounding-box centre was wrong; fixed with a least-squares circle fit
  (centre (0.1524, 0), radius 0.1524, residual 4e-7) and endpoints preserved. Lesson: when one participant aborts at
  startup the other blocks in `initialize()` until its alarm.

## Test C — cross-wired, parallel-implicit (optional, informative): RUN 2026-12-01

`phase11/crosswired/`: `in.cross` = the mirror input with `-var vs` for the free-stream speed (A 2634.1 m/s, B 1317.05 m/s),
each wall set from the OTHER side's flux; `precice-config-{none,aitken}.xml` = parallel-implicit, 8 windows, max 10
iterations, relative convergence measure 0.15 on both fluxes (the exchanged data), Aitken on both fluxes in the second.

| variant | ranks | advances per side | received == sent (7900 values, exact) | iterations per window | final mean wall T: A (from B's flux) / B (from A's flux) | mean own flux A / B |
|---|---|---|---|---|---|---|
| no acceleration | 1 each | 80 (8 × 10) | 0 mismatches | 10, never converged | 230.7 K / 404.1 K | 3826 / 297 W/m² |
| no acceleration | 4 each | 80 | 0 mismatches | 10, never converged | 219.2 K / 405.8 K | 3660 / 279 W/m² |
| Aitken (both fluxes) | 4 each | 80 | 6344 differ — expected: acceleration relaxes the received data by design | 10, never converged | 225.0 K / 408.6 K | 3756 / 292 W/m² |

- Machinery: two parallel SPARTA participants, parallel-implicit, both repeating windows in lockstep (80 sampling
  blocks each, run stopped at step 20000 on both sides), no errors, no strays.
- Data: without acceleration every received flux equals the partner's sent flux in every iteration and both
  directions (exact, 7900 values at 1 and 4 ranks). With Aitken the received values are the relaxed ones, as preCICE
  defines them; that is not a transfer error.
- Convergence: never, at 0.15 on the fluxes — consistent with Phase 7: in a PARALLEL implicit scheme the convergence
  measure and the acceleration necessarily act on the exchanged data, here the noisy DSMC fluxes (B's flux is small,
  ~300 W/m², so its relative re-sample noise is far above 0.15). This is the concrete form of the D5 argument for a
  serial scheme with the measure on the smooth temperature.
- Physics plausibility: cross-wiring shows as intended — A's wall, fed by the half-speed flow's flux, settles near
  220–230 K; B's wall, fed by the full-speed flux, near 405 K; the two runs are clearly different and stable.
- No pass criterion was defined; nothing here contradicts the gates.

## Lessons

- Equal-style variables are 15-digit strings when referenced from other variables: inline constants for bit-exact laws.
- Guard `^` against negative bases in surf-style variables (`abs`).
- Check fix IDs against the whole input before adding fixes (`fix 3` existed).
- Two mpirun jobs in one directory with sockets work with 4×2, 4×3, 1×1 ranks; nothing was killed by name here
  (launchers rely on `wait` and alarms only), no collisions.
