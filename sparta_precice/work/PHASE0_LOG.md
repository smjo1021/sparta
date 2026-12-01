# Phase 0 log — preCICE works on this Mac by itself

Date: 2026-11-27. Gate T0: PASSED (T0.1, T0.2, T0.3 all pass). Plan: `../SPARTA_PRECICE_ADAPTER_PLAN.md` §4 Phase 0.
Everything below was run on this machine; outputs are kept under `../phase0/`.

## Install

- `brew install precice` → precice 3.5.0_1 (bottle), log `phase0/brew_install_precice.log` (exit 0, ~45 min,
  dominated by PETSc 3.26.1 built from source).
- Pulled/updated by the formula: boost 1.92.0_1, eigen 5.0.1, metis 5.1.0, ginkgo 1.11.0, kokkos 5.3.0,
  petsc 3.26.1, libomp 23.1.6, numpy 2.5.5, python@3.15 3.15.0→3.15.2, sqlite, hwloc 2.14→2.16, libevent,
  ca-certificates, and **Open MPI 5.0.10 → 5.0.11**.
  NOTE for other projects on this Mac (PICLas is built against Homebrew MPI): patch-level upgrade, same
  ABI expected; if PICLas misbehaves, this upgrade is the first suspect.
- `precice-version`: `3.5.0; MPI_COMMUNICATION=Y; PETSC_MAPPING=Y; GINKGO_MAPPING=Y; PYTHON_ACTIONS=Y;
  BINDINGS_C=Y; BINDINGS_FORTRAN=Y; CXX=AppleClang`.
- `pkg-config --cflags --libs libprecice` → `-I.../Cellar/precice/3.5.0_1/include -L.../lib -lprecice`.
- CMake config: `~/homebrew/lib/cmake/precice/preciceConfig.cmake` (target `precice::precice`).
- Python: venv `sparta_precice/venv` (Homebrew Python 3.14.8); `pip install pyprecice` → pyprecice 3.5.0,
  mpi4py 4.1.2, numpy 2.5.5 (log `phase0/pip_pyprecice.log`); `import precice` OK, version string matches.

## T0.1 — C++ link smoke test: PASS

- `phase0/smoke/` (CMake, C++17, `find_package(precice 3 REQUIRED CONFIG)`, `precice::precice`).
- First attempt FAILED to compile: `precice::getVersionInformation()` is declared in
  `<precice/Tooling.hpp>`, which `<precice/precice.hpp>` does not include. Fixed by including
  `Tooling.hpp` (and `Version.h` for the `PRECICE_VERSION` macro). Recorded in plan §9.1.
- Output: `precice version info: 3.5.0;...` and `PRECICE_VERSION macro: 3.5.0`, exit 0.
- `otool -L` shows `libprecice.3.dylib (current version 3.5.0)`.

## T0.2 — C++ solverdummy (SolverOne) vs Python solverdummy (SolverTwo): PASS

- Sources pinned to tags v3.5.0 of `precice/precice` (cpp dummy, shipped `precice-config.xml`) and
  `precice/python-bindings` (py dummy); SHA-256 in the earlier shell output, files under
  `phase0/downloads/` (read before running). C++ dummy built with the shipped CMakeLists (C++11 target).
- Launcher `phase0/run_t02.sh` (both participants in `phase0/t02_run/`, sockets, exchange dir ".").
- Result: `cpp exit=0  py exit=0`; `precice-SolverOne-iterations.log` and `-SolverTwo-` both:
  TimeWindow 1: Iterations 2, TimeWindow 2: Iterations 2, Convergence 0 — exactly the prediction
  (2 windows × max-iterations 2, no convergence measure configured; the validator warns about that).
- First launch attempt was MY error, not preCICE's: a malformed one-liner backgrounded the
  `mkdir && cd && cp && cpp` chain, so the Python dummy ran in a different directory and both
  waited forever on the handshake. Killed, cleaned, replaced by the script. Lesson: always launch
  both participants from a script in one directory.

## T0.3 — `precice-config-validate` on the draft SPARTA/MR config: PASS after one correction

- Draft `phase0/config_draft/precice-config.xml` (names from plan §2.1: HeatFlux, Pressure, Shear,
  MassFlux → MR; Temperature → SPARTA; MR first, SPARTA second, serial-implicit,
  `time-window-size method="first-participant"`, Aitken).
- v1 REJECTED (kept as `precice-config.v1_rejected.xml`):
  "For serial implicit coupling schemes, only data exchanged from the second to the first participant
  can be used for acceleration ... you configured data Temperature ... exchanged from MR to SPARTA."
  → With MR first / SPARTA second, acceleration can only act on SPARTA's data (HeatFlux etc.),
  i.e. on the NOISY DSMC quantity, not on Temperature. Design consequence recorded as decision D5
  in the plan (§2.2, §7).
- v2 (acceleration data = HeatFlux): "No major issues detected" for participant SPARTA and MR (exit 0).
  Shipped dummy config also validates (exit 0, with the expected no-convergence-measure warning).
- The validator does not check participant/mesh ownership at runtime; T3.4 (empty ranks) remains open.

## Open items carried forward

- D5 (new): where acceleration acts in serial-implicit coupling (see plan §7).
- Open MPI upgrade note above.
