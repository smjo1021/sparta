# Phase 1 log — baseline SPARTA build, regression harness, determinism

Date: 2026-11-27. Gate T1: PASSED with one documented caveat on T1.1 (below).
Plan: `../SPARTA_PRECICE_ADAPTER_PLAN.md` §4 Phase 1. Artifacts under `../phase1/`, baseline under `baseline_e071055f/`.

## Build

- Tree: `Codebase/sparta_new/sparta` at `e071055f` (version string `27 Aug 2026`), unmodified.
- CMake build dir `sparta/build_mpi` (preset `cmake/presets/mac_mpi.cmake`, Release, `SPARTA_ENABLE_TESTING=ON`,
  no optional packages). Binary `build_mpi/src/spa_mac_mpi`. Build log `sparta/build_mpi_build.log` (exit 0).
- **PATH hazard (affects every future build on this Mac):** `~/anaconda3/bin` precedes Homebrew on the PATH,
  so the preset's bare `mpic++` resolved to a broken Anaconda wrapper (configure failed), `FindMPI` picked
  Anaconda's `libmpi` for C, and `MPIEXEC` resolved to Anaconda's MPICH-style `mpiexec`, which rejects
  `--oversubscribe` (all 18 ctest tests "failed" in 0.05 s with no log written). Fix, now in the cache:
  `-DCMAKE_CXX_COMPILER=~/homebrew/bin/mpicxx -DMPI_C_COMPILER=~/homebrew/bin/mpicc
   -DMPI_CXX_COMPILER=~/homebrew/bin/mpicxx -DMPIEXEC_EXECUTABLE=~/homebrew/bin/mpiexec`.
  Verified in `CMakeCache.txt`: MPI_C from `homebrew/Cellar/open-mpi/5.0.11`. The ctest Python interpreter
  is whatever `python3` is first on PATH (currently the ionq venv); the harness only needs the stdlib.
- SPARTA's manual §6.7 (`doc/Section_howto.txt:624-680`) documents three coupling routes; the plan is route (1)
  (new fix calling the other code as a library during timestepping). `examples/COUPLE` is not in the distribution.

## Tools written

- `tools/compare_dumps.py` — block-by-block, id-sorted comparison of SPARTA text dumps (default tolerance 0 = bit-identity;
  `--atol/--rtol` optional); self-test on a non-dump text file OK.
- `tools/run_case.sh` — runs one case in a fresh `run_<tag>_np<N>` directory with Homebrew `mpirun`.
- `phase1/run_t12.sh` — the T1.2 driver; `phase1/cases/*` = example inputs with appended `compute surf`/`fix ave/surf`/`dump surf`
  lines (the examples themselves are untouched).

## T1.1 — SPARTA ctest regression (18 tests): 14 PASS, 4 FAIL (stale gold logs) — accepted, see caveat

- Run: `ctest -R` over `in.sphere{,.distributed}`, `in.emit.surf.flow`, `in.custom.circle.file{,.fix}{,.distributed}`,
  `in.circle.adjust`, `in.sphere.adjust`, each at 1 and 4 ranks. Log `phase1/ctest_t11.log`.
- PASS (14): sphere (gold 11Sep23), emit.surf.flow (gold 4Mar25/31Oct25), custom.circle.file* (gold 4Mar25),
  all with the harness's absolute tolerance 1e-7 on every stats column.
- FAIL (4): `circle.adjust` and `sphere.adjust` at 1 and 4 ranks, gold logs `log.14Oct24.*` made with
  "SPARTA (4 Sep 2024)". circle.adjust mpi_1: Step/Np/Natt/Ncoll/Nscoll identical to the gold through step 1500;
  Ngrid differs from step 1250 (3018 vs 3030); particle counts diverge from step 1750.
  Explanation (evidence, not assumption): the adjust_temp inputs use `compute lambda/grid` + `fix adapt` +
  custom per-surf temperature, and all of those changed after the logs were blessed:
  `git log --since=2024-10-14 -- src/adapt_grid.cpp src/compute_lambda_grid.cpp ...` shows commits 2025-03-18/19
  (lambda/grid doc+code), 2026-03-04, 2026-08-14/20/22; surf-collide RNG moved to the base class (48e48fe2),
  CUSTOM per-surf temperature segfault fix (#641). The upstream last re-blessed `examples/adjust_temp` logs on
  2024-10-14 (`git log -- examples/adjust_temp`). The first deviation is in the adapted grid count, i.e. in the
  adaptation path, consistent with this. The 14 passing tests (gold logs 2023–2025, including the sphere
  diffuse-wall cases) show the core DSMC + diffuse surface path is numerically unchanged.
- Caveat for the plan: T1.1 is a sanity check of the harness and build, not a correctness proof; the shipped
  adjust_temp gold logs are stale upstream. **Our own baseline (T1.2 outputs, archived) replaces them** for
  every later gate. If needed later, `ctest` can be pointed at re-blessed logs with `tools/testing/rebless.sh`;
  NOT done, to keep the upstream tree unmodified.

## T1.2 — Determinism / bit-identity (the actual criterion for later gates): PASS

- Five cases × {1, 4 ranks} × two runs (tags a, b), identical seed, `global comm/sort yes` present in all inputs:

| case | source example | surfs | steps | dumps compared | result (np=1 / np=4) |
|---|---|---|---|---|---|
| adjust_circle | adjust_temp/in.circle.adjust (+dump `id f_1 s_temperature`) | 50 lines | 2000 | 9 blocks, 450 rows | bit-identical / bit-identical |
| adjust_sphere | adjust_temp/in.sphere.adjust (+dump) | 300 tris | 2000 | 9 blocks, 2700 rows | bit-identical / bit-identical |
| custom_file | custom/in.custom.circle.file.fix (+compute surf etot press, ave/surf 250, dump `id s_tsurf f_qa[*]`) | 50 lines | 2000 | 9 blocks, 450 rows | bit-identical / bit-identical |
| emit_surf | emit/in.emit.surf.flow (+compute surf etot press mflux, ave 100, dump) | 50 lines | 300 | 4 blocks, 200 rows | bit-identical / bit-identical |
| sphere_dist | sphere/in.sphere.distributed (+compute surf etot press, ave 250, dump) | 1200 tris | 1000 | 5 blocks, 6000 rows | bit-identical / bit-identical |

- Stats blocks (CPU column removed) identical for every pair. Driver output `phase1/t12.log` ends `T1.2 overall FAIL=0`.
- Non-triviality checked: adjust_circle `s_temperature` evolves (surf 1: 787.0 K at step 250 → 702.9 K at step 2000,
  flux 1.96e4 → 1.25e4); custom_file `s_tsurf` follows the file schedule (15 → 1500 → 15); sphere_dist pressures nonzero.
- Baseline archived: `work/baseline_e071055f/<case>/np{1,4}/{in.case,log.a,dump.surf.txt}` (568 KB) with README.

## Lessons / carried forward

- Always pass compiler, MPI wrappers and MPIEXEC explicitly on this Mac (Anaconda shadows Homebrew).
- `examples/sphere/data.sphere` has 1200 triangles (the 300-tri sphere is `examples/adjust_temp/sphere.surf`).
- Gate T2.2 will compare the package-enabled binary against `work/baseline_e071055f` with tolerance 0.
