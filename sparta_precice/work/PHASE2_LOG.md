# Phase 2 log — PRECICE package skeleton: link preCICE, change nothing

Date: 2026-11-27. Gate T2: PASSED (T2.1–T2.5). Plan §4 Phase 2. Artifacts under `../phase2/`.

## Code added (SPARTA tree `sparta_new/sparta`, uncommitted, upstream files untouched except 4 build-system edits)

- `src/PRECICE/fix_precice.h` — `FixStyle(precice,FixPrecice)`; no preCICE include (pimpl `Impl`), so `modify.cpp`
  (C++11) can include it via `style_fix.h`.
- `src/PRECICE/fix_precice.cpp` — parses `fix ID precice group Nevery config participant mesh [keywords]`;
  checks implicit surfs (first), surfs exist, group, Nevery > 0; keywords `write/read/checkpoint/dt/init` → "not
  implemented yet"; constructs `precice::Participant(name, xml, me, nprocs, &world)` inside try/catch
  (`std::exception` → `error->one`); prints the preCICE version string; `end_of_step()` empty; `compute_scalar()` = 1.
- `src/PRECICE/CMakeLists.txt` (mirrors `src/VTK`, plus `target_compile_features(... cxx_std_17)`),
  `src/PRECICE/Install.sh` + `Makefile.sparta` (Makefile route: `-DSPARTA_PRECICE -std=c++17`, pkg-config `libprecice`).
- Edits: `cmake/common/set/sparta_options.cmake` (+`PKG_PRECICE`, `BUILD_PRECICE`),
  `cmake/common/process/sparta_build_options.cmake` (+PKG block, +`find_package(precice 3 REQUIRED CONFIG)` block),
  `src/CMakeLists.txt` (+`add_subdirectory(PRECICE)`), `src/Makefile` (`PACKAGE = fft python precice`).

## T2.1 — three builds: PASS

| build | how | result |
|---|---|---|
| (a) CMake, no package | `build_mpi` reconfigured after the edits (`PKG_PRECICE=OFF`), rebuilt | exit 0; `otool -L` shows no libprecice |
| (b) CMake, `-DPKG_PRECICE=ON` | `build_mpi_precice` (same explicit Homebrew compiler/MPI/mpiexec flags as Phase 1) | exit 0; `pkg_precice` static lib built from `fix_precice.cpp` as C++17; binary links `libprecice.3.dylib` (3.5.0) and Homebrew `libmpi` |
| (c) Makefile | `make yes-precice; make -j8 mac_mpi CC=…/mpicxx LINK=…/mpicxx` in `src/` | exit 0; binary links `libprecice.3.dylib`; ran `in.valid` bit-identical to baseline; after refreshing the package copy, `in.implicit`/`in.badxml` give the intended errors. Then `make no-precice; make purge`, removed `Obj_mac_mpi`, `spa_mac_mpi`, `Makefile.package*` and the BSD-sed `-e` backup files; `git status` shows only the 4 edits + `src/PRECICE/` |

Note: the two `-DSPARTA_PRECICE` occurrences in `SPARTA_DEFAULT_CXX_COMPILE_FLAGS` (PKG and BUILD blocks) mirror the VTK pattern; harmless.

## T2.2 — package compiled, fix NOT used: bit-identical to baseline: PASS

`phase2/run_t22.sh` with the FINAL (b) binary: 5 cases × {1,4} ranks, all dumps `OK ... max |diff| = 0`, all stats
identical (`phase2/t22_final.log`, `T2.2 overall FAIL=0`). (An earlier run with the pre-fix binary also passed, `t22.log`.)

## T2.3 — binary (a) with `fix precice`: PASS

`ERROR: Unrecognized fix style (modify.cpp:372)`, exit 1. The absence of the package is detectable, not silent.

## T2.4 — negative inputs on binary (b): PASS (after two corrections)

| input | result |
|---|---|
| `in.nosurf` (fix before `read_surf`) | `Cannot use fix precice with no surfs defined`, exit 1 |
| `in.implicit` (`global surfs implicit`, then fix, before `read_surf`) | `Cannot use fix precice with implicit surfs`, exit 1 |
| `in.badgroup` | `Fix precice group ID does not exist`, exit 1 |
| `in.keyword` (`write HeatFlux f_1`) | `Fix precice keyword write is not implemented yet`, exit 1 |
| `in.badxml` (nonexistent config), 1 and 4 ranks | `ERROR on proc N: Fix precice: preCICE error: XML parser was unable to open configuration file ...`, exit 1, no stray processes |

Corrections made during the gate (both are real findings, recorded in the plan §3.1):
1. My first `in.implicit` put `global surfs implicit` after `read_surf`; SPARTA itself rejects that
   ("Cannot set global surfs when surfaces already exist") before the fix runs. The fix now checks the implicit flag
   BEFORE the surfs-exist check so the mode is rejected even when no implicit surfs have been read yet.
2. preCICE raised an uncaught `precice::Error` → `abort()` (exit 134, stack trace, a stray rank at 4 procs). The
   constructor now catches `std::exception` and calls `error->one`.

## T2.5 — valid `fix precice` line, nothing exchanged: PASS

`in.valid` = adjust_circle case + `fix pc precice all 250 precice-config.xml SPARTA SPARTA-Mesh` (draft XML from Phase 0).
Final binary, 1 and 4 ranks: preCICE parses the XML, the fix prints the version line, 2000 steps run, surface dumps
bit-identical to the baseline, and at exit every rank logs "Implicitly finalizing in destructor" (no error for a
Participant that never called `initialize()`).

## Lessons

- See plan §3.1 "Build-system facts learned in Phase 2": Makefile route pollutes `src/` (copies + `style_*.h`) and
  must be cleaned (`make no-precice; make purge`) before any CMake build; BSD `sed -i -e` leaves `-e` backups;
  preCICE errors are exceptions; destructor finalizes implicitly.
- A 4-rank abort via `abort()` can leave a rank running; always `ps` after negative tests.
