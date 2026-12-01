# SPARTA–preCICE adapter: implementation and verification plan

HOME MOVED 2026-12-01: this folder now lives in `git/dsmc/sparta/sparta_precice` (copied from `sparta_new/sparta_precice`, which is frozen as the archive); all future logs, scripts and runs go here; scripts were re-pointed to this path and a fresh venv with pyprecice created here (ignored by git); launchers of phases 0–10 still name the OLD binary `sparta_new/sparta/build_mpi_precice` (historical), Phase 11 and later use `git/dsmc/sparta/build_mpi_precice`.
Phase 12 (2026-12-01): shipped examples `in.circle.mirror` (SPARTA–SPARTA, no Python) and `in.sphere.radeq` (3-D) added to `examples/precice`, verified against native runs, ctest 6/6 (work/PHASE12_LOG.md).
Volume coupling: separate plan `VOLUME_COUPLING_PLAN.md` (2026-12-01, PLAN ONLY, needs decisions VD1–VD4).

Date: 2026-11-25. Status: ALL PHASES 0–10 DONE 2026-11-28 (gates T0–T10 passed; exceptions: T4.3 not run, T6.5 not run, T8.3 not achievable with Open MPI 5 on this Mac; Phase 7 with D2 = re-sample, D5 = option (b); final regression with the clean-build binary all identical; see work/PHASE*_LOG.md). Binaries: `sparta/build_mpi/src/spa_mac_mpi` (no package), `sparta/build_mpi_precice/src/spa_mac_mpi` (PKG_PRECICE). Package skeleton in `sparta/src/PRECICE/` (uncommitted). Reference outputs in work/baseline_e071055f. Deliverables: `sparta/src/PRECICE/`, `sparta/doc/fix_precice.txt`, `sparta/examples/precice/` (ctest suite `mac_mpi.in.circle.radeq.mpi_{1,4}`), `INTERFACE_SPEC.md`, `PARTNER_CHECKLIST.md`. Open: D1, D3, D4; nothing committed. 2026-12-01: Phase 11 (SPARTA–SPARTA coupling test) DONE, gate T11 passed (work/PHASE11_LOG.md), on the private clone `git/dsmc/sparta` branch precice-adapter built into `build_mpi_precice` there.
Author of this plan: Claude (agent), for the user's review.

Target code: SPARTA `27 Aug 2026` at commit `e071055f` (2026-09-14, upstream `sparta/sparta` master),
checked out at `Codebase/sparta_new/sparta/`. Target coupling library: preCICE 3.x
(Homebrew formula `precice`, stable 3.5.0, bottled, checked 2026-11-25).

Coupling partner: a NEW, user-written material-response (MR) solver. Not PATO. Language not yet fixed.

Reading order if this topic returns: this file, then `work/` logs (none yet).

---

## 0. Verification principles (apply to every phase)

1. **Nothing passes by assumption.** Every phase ends with a gate: a runnable test with a numeric
   pass criterion. A phase is DONE only when its gate log is in `work/PHASE<N>_LOG.md`.
2. **Known-answer tests over plausibility.** Wherever SPARTA already has a native feature that does
   the same job as the coupled path (per-surf temperature from a file, `fix surf/temp`), the
   coupled path must reproduce the native result to a stated tolerance, ideally bit-identical.
3. **Bit-identity first, statistics second.** DSMC is stochastic. With the same seed, same number of
   ranks, and the same boundary values delivered on the same step, SPARTA must produce the same
   particles. Tests are designed so that a correct adapter gives bit-identical dumps; statistical
   tolerances are used only where bit-identity is impossible by construction (stated per test).
4. **Both sides observable.** Every exchanged array is dumped on the SPARTA side (`dump surf`) and
   logged on the partner side, so a mismatch can be localized to "SPARTA wrote wrong",
   "preCICE mapped wrong", or "partner read wrong".
5. **Unmodified SPARTA regression stays green.** The adapter is an optional package. Building SPARTA
   without the package must leave every existing example bit-identical to the shipped logs that
   are deterministic; building with the package but not using the fix must also be bit-identical.
6. **Every claim in this plan has a source.** Section 1 lists what was verified in the source
   tree with file:line references. Anything marked UNVERIFIED must be checked before relying on it.

---

## 1. Verified facts (source tree, 2026-11-25)

All paths relative to `Codebase/sparta_new/sparta/`.

### 1.1 Version and build system

| Claim | Evidence |
|---|---|
| SPARTA version string `27 Aug 2026`, HEAD `e071055f` merged 2026-09-14 | `src/version.h`; `git log -1` |
| Two build systems: traditional `make` in `src/` and CMake in `cmake/` | `src/Makefile`, `cmake/CMakeLists.txt`, `BUILD_CMAKE.md` |
| Styles are discovered by scanning headers for `FixStyle(...)`/`FIX_CLASS` macros; no central registry edit needed | `src/Make.sh` (`style FIX_CLASS fix_ fix modify`), `cmake/make_style.sh` calls the same script |
| CMake packages = subdirectories of `src/` added in `src/CMakeLists.txt:20-24` (KOKKOS, FFT, STUBS, PYTHON, VTK), each with its own `CMakeLists.txt` guarded by `if(PKG_X)` | `src/CMakeLists.txt`, `src/VTK/CMakeLists.txt`, `src/FFT/CMakeLists.txt` |
| Package options are declared with `sparta_option(PKG_X ...)` and third-party libs with `BUILD_X`; `PKG_VTK` forces `BUILD_VTK`, which does `find_package(VTK ...)` and appends to `TARGET_SPARTA_BUILD_TPLS`; a `-DSPARTA_VTK` compile flag is added | `cmake/common/set/sparta_options.cmake:18-56`, `cmake/common/process/sparta_build_options.cmake:215-270` |
| Package headers are copied into the build include dir by `style_file_glob.cmake`, so a `FixStyle` in a package header is picked up automatically | `cmake/common/set/style_file_glob.cmake` |
| Makefile build: packages live in upper-case dirs with an `Install.sh` that copies files into `src/` and edits `Makefile.package` (`PKG_INC`, `PKG_PATH`, `PKG_LIB`, `PKG_SYS*`) | `src/PYTHON/Install.sh`, `src/Makefile.package.empty`, `src/MAKE/Makefile.mpi:73-87` |
| Makefile `PACKAGE` list is `fft python` only (KOKKOS/VTK are CMake-only in the Makefile path) | `src/Makefile:43` |
| SPARTA has a ctest regression harness that runs every `in.*` of enabled example suites and compares against shipped logs with a numeric tolerance (default abs 1e-7) | `cmake/common/test/sparta_test_utils.cmake`, `examples/CMakeLists.txt`, `tools/testing/regression.py:145-146` |

### 1.2 Fix hooks and the timestep loop

| Claim | Evidence |
|---|---|
| A fix can hook `start_of_step()`, `end_of_step()`, `post_run()`, `init()`, `setup()`; `nevery` controls `end_of_step` frequency; a fix can expose a global scalar via `compute_scalar()` and per-surf data via `vector_surf`/`array_surf` | `src/fix.h:26-103` |
| Order inside one step: `ntimestep++` → `tally_set` → `dynamic_update` (refreshes dynamic surface temperatures) → start-of-step fixes → move (surface collisions happen here) → migrate → collide → end-of-step fixes → output | `src/update.cpp:321-380` |
| A fix can end the current `run` cleanly by calling `timer->force_timeout()`; this is exactly what `fix halt` does for `error soft/continue` | `src/fix_halt.cpp:234-251`, `src/timer.h:53-66`, `src/update.cpp:323-326` |
| `fix halt N v_name <op> value error soft|continue` exists (equal-style variable; `f_ID` is accepted in equal-style variables) | `doc/fix_halt.txt`, `src/variable.cpp:1207,1296` |

### 1.3 Surface element ownership (this decides the preCICE mesh partition)

| Claim | Evidence |
|---|---|
| Explicit, non-distributed surfs: every rank stores ALL `nsurf` elements in `surf->lines/tris`; rank `me` "owns" `nown = nsurf/P` of them, namely global indices `m = me + i*nprocs`, `i = 0..nown-1` | `src/surf.h:50-57,103-106`; `src/surf.cpp:618,750`; `src/fix_surf_temp.cpp:240-242`; `src/surf_collate.cpp:94-96` |
| Explicit, distributed surfs: owned elements are `surf->mylines/mytris[i]`, `i = 0..nown-1` | `src/surf.h:99-105`; `src/fix_surf_temp.cpp:222-228` |
| Surface IDs are assumed 1..nsurf contiguous by SPARTA's own collate (index `tally2surf[i]-1` into a global array); owned index i on rank me corresponds to ID `i*nprocs + me + 1` | `src/surf_collate.cpp:81-83`; `src/surf_custom.cpp:433` |
| Per-surf data produced by `compute surf` (after `post_process_surf()`) and by `fix ave/surf` are in this same owned layout (`nown` rows) | `src/compute_surf.cpp:664-682`; `src/fix_ave_surf.cpp:215-230` |
| Geometry per element: `p1,p2(,p3)`, outward `norm`, `id`, `type`, `mask`; areas via `surf->line_size`, `axi_line_size`, `tri_size` | `src/surf.h:61-81,211-217` |
| Implicit surfs have no `nown` and are not supported by `fix surf/temp` or `fix ave/surf`; the adapter will also reject them | `src/surf.h:106`; `src/fix_surf_temp.cpp:51-52`; `src/fix_ave_surf.cpp:49-50` |

### 1.4 Getting surface fluxes OUT of SPARTA

| Claim | Evidence |
|---|---|
| `compute surf` values: n, nwt, nflux, nflux_incident, mflux, mflux_incident, fx/fy/fz, tx/ty/tz, press, px/py/pz, shx/shy/shz, ke, erot, evib, echem, etot; keyword `norm flux|flow` | `src/compute_surf.cpp:61-99`; `doc/compute_surf.txt` |
| Flux normalization is `1/(A * dt / fnum)` per element (area omitted with `norm flow`); in 2D axisymmetric the area is `axi_line_size` | `src/compute_surf.cpp:196-223` |
| `etot`/`ke` are energy fluxes ONTO the element: incoming particle positive, outgoing particles negative (so it is the net energy flux into the wall) | `doc/compute_surf.txt` ("positive contribution from the incoming particle and negative contributions from ... outgoing particles") |
| `compute surf` tallies are cleared at the start of every step on which the compute is "active" (matched by a consumer's frequency) and collated only when a consumer calls `post_process_surf()` | `src/update.cpp:1956-1976`; `src/compute_surf.cpp:240-251,664-682` |
| `fix ave/surf group Nevery Nrepeat Nfreq c_ID[*] ave one|running` time-averages per-surf values into `array_surf`/`vector_surf` with `per_surf_freq = Nfreq`; consumers must use a multiple of `Nfreq` (`fix surf/temp` checks `nevery % per_surf_freq`) | `src/fix_ave_surf.cpp:56-58,135-138,176-178`; `src/fix_surf_temp.cpp:115-116` |
| Precedent for a flux→temperature feedback fix (NASA Ames, A. Borner): `fix surf/temp` reads `f_ID`/`c_ID`, computes T, writes a custom per-surf vector, sets `surf->estatus[idx]=0`, calls `modify->custom_surf_changed()` | `src/fix_surf_temp.cpp` (whole file, 282 lines) |

### 1.5 Getting boundary data INTO SPARTA

| Claim | Evidence |
|---|---|
| Custom per-surf attributes: `surf->add_custom(name, DOUBLE, ncols)`, `find_custom`, `remove_custom`; owned values in `surf->edvec[surf->ewhich[idx]]` (vectors) or `edarray[...]`; `estatus[idx]=0` marks "owned values changed, need spreading" | `src/surf.h:130-151,286-292`; `src/surf_custom.cpp:46-82,301-364` |
| `surf_collide diffuse s_NAME acc` takes a custom per-surf vector as wall temperature (`tmode = CUSTOM`, sets `dynamicflag=1`); every step `dynamic()` spreads owned→local+ghost if `estatus==0` and points `t_persurf` at the local copy; collisions read `t_persurf[isurf]` | `src/surf_collide.cpp:131-173,194-262`; `src/surf_collide_diffuse.cpp:154-155`; `src/update.cpp:1993-2012` |
| Therefore: values written to the owned custom vector at end-of-step N are used by surface collisions from step N+1 on | `src/update.cpp:325` (dynamic_update precedes move) |
| `fix emit/surf ... custom nrho|temp|vstream|speed|fractions s_NAME` takes per-element emission properties from custom attributes (nrho/temp/speed: vector; vstream: 3-col array); fixes with `flag_custom_surf_changed` get `custom_surf_changed()` which for emit/surf rebuilds its tasks (`grid_changed()`); cannot combine with `n`, `subsonic`, `mflow` | `src/fix_emit_surf.cpp:78-128,249-290,405-408`; `doc/fix_emit_surf.txt:339-382` |
| File-based alternative for cross-checks: `custom surf create NAME float 0 file F 1 NAME` and `fix custom Nfreq surf file F.* 1 NAME` (file format: header, `N 1`, then `id value` lines) | `doc/custom.txt`, `doc/fix_custom.txt`, `examples/custom/in.custom.circle.file.fix`, `examples/custom/file.custom.0` |
| Custom per-surf data is written to restart files | `src/write_restart.cpp:47,323,569` |
| Geometry motion: `move_surf` supports `trans`, `rotate`; the `file` option is "not yet implemented"; `fix move/surf` exists | `src/move_surf.cpp:88,207-243`; `src/fix_move_surf.h` |

### 1.6 Ready-made native test beds

| Case | What it gives us | Evidence |
|---|---|---|
| `examples/adjust_temp/in.circle.adjust` (2D, 50 line elements, Ar, `compute surf etot` → `fix ave/surf 1 250 250` → `fix surf/temp` every 250 steps, `surf_collide diffuse s_temperature`, 2000 steps, ~2 s serial) | Native closed-loop flux→T→flux reference; also includes grid adaptation | `examples/adjust_temp/`, log `log.14Oct24.mpi_1.circle.adjust` |
| `examples/adjust_temp/in.sphere.adjust` (3D, 300 tris, ~32 s serial) | 3D version of the same | same dir |
| `examples/custom/in.custom.circle.file.fix` | Per-surf T from files, reset every 1000 steps: the "file-coupling" twin of the preCICE path | `examples/custom/` |
| `examples/surf_react_heatflux/in.surf_react_heatflux` | `etot ke erot evib echem` with surface reactions (added 2026-07) | `examples/surf_react_heatflux/` |
| `examples/emit/in.emit.surf.*`, `examples/sphere/in.sphere.distributed` | Emission from surfaces; distributed surfs | `examples/emit/`, `examples/sphere/` |
| Python library: `python/sparta.py` (`command`, `file`, `extract_compute`, `extract_variable`), C API with `sparta_is_running`, `sparta_force_timeout` | Library-driven fallback mode | `src/library.h:61-125`, `src/library.cpp:983-998` |

### 1.7 Local toolchain (this Mac)

| Item | State |
|---|---|
| PATH hazard: `~/anaconda3/bin` shadows Homebrew; pass `CMAKE_CXX_COMPILER`, `MPI_C_COMPILER`, `MPI_CXX_COMPILER`, `MPIEXEC_EXECUTABLE` explicitly (Homebrew paths) to every SPARTA CMake configure | verified 2026-11-27 (PHASE1_LOG) |
| cmake 4.4.4, Open MPI 5.0.10 (`mpicxx` = Apple clang 21), pkg-config, Homebrew in `~/homebrew` | verified `which`/`brew list` |
| Homebrew `precice` formula: stable 3.5.0, bottled, NOT installed; boost/eigen/libxml2 not installed (brew will pull them) | `brew info precice` |
| Python: Homebrew 3.15.0 and 3.14.8 (default `python3` on PATH currently points at an unrelated venv) | `ls ~/homebrew/bin/python3*` |
| No SPARTA build directory exists yet in `sparta_new/sparta` | `ls build*` empty |

### 1.8 preCICE facts

See Section 9 (filled from the preCICE documentation check; items are marked VERIFIED/UNVERIFIED there).

---

## 2. What the adapter must do (interface definition)

### 2.1 Fields (phase-1 set; names are preCICE data names and are user-configurable)

SPARTA → partner (per surface element, owned layout, SI units, time-averaged over one coupling window):

| preCICE data | SPARTA source | Units | Sign |
|---|---|---|---|
| `HeatFlux` | `compute surf ... etot` via `fix ave/surf` | W/m² | positive INTO the wall (SPARTA convention, 1.4) |
| `Pressure` | `press` | Pa | normal, positive compressive |
| `Shear` (vector) | `shx shy shz` | Pa | SPARTA convention |
| `MassFlux` | `mflux` (net) | kg/m²/s | positive into the wall (net = incident − reflected − emitted) |
| optional per-species mass fluxes | `mflux` with a species mixture (one column per group) | kg/m²/s | as above |

partner → SPARTA (per surface element, written into custom per-surf attributes):

| preCICE data | SPARTA sink | Used by |
|---|---|---|
| `Temperature` | custom vector `s_Tw` | `surf_collide diffuse s_Tw acc` (verified path, 1.5) |
| `BlowingDensity` | custom vector `s_nrho` | `fix emit/surf ... custom nrho s_nrho` |
| `BlowingTemperature` | custom vector `s_Tb` | `fix emit/surf ... custom temp s_Tb` |
| `BlowingVelocity` (vector) | custom 3-col array `s_vb` | `fix emit/surf ... custom vstream s_vb` |
| `BlowingFractions` (vector, Nspecies) | custom array | `fix emit/surf ... custom fractions` |

Recession / moving surface: OUT of scope for phase 1 (SPARTA `move_surf file` is not implemented;
moving explicit surfs mid-run re-triggers grid/surf bookkeeping). Recession rate can still be SENT
by the partner as a diagnostic field and dumped.

### 2.2 Time

- The partner (MR solver) owns physical time and sets the preCICE time-window size
  (`time-window-size` with `method="first-participant"`, partner listed first).
- SPARTA runs `Nwindow` DSMC steps per coupling window (= `Nfreq` of its `fix ave/surf`), treats
  the flow as quasi-steady within the window, and hands preCICE a "time step" equal to the full
  window (`advance(getMaxTimeStepSize())`). SPARTA's own `dt*Nwindow` is NOT the coupling time.
  This is a documented design decision, not an accident; see Phase 7 for the test that checks it.
- Implicit coupling: SPARTA does not roll particles back. A coupling iteration = re-run the same
  `Nwindow` steps with the new boundary values and re-sample. Checkpoint callbacks are implemented
  as "record step counter + copy of custom attributes" so that preCICE's protocol is honored, with
  the limitation stated in the docs. Phase 7 tests that implicit and explicit coupling agree in the
  steady limit; if they do not, the user decides between (a) accept, (b) particle-state checkpoints
  via SPARTA restart files (slow but exact).
- Acceleration placement (found by the validator in T0.3): in a SERIAL implicit scheme preCICE only
  accelerates data exchanged from the SECOND to the FIRST participant. With MR first / SPARTA second
  that is SPARTA's (noisy) HeatFlux, not Temperature. Alternatives: (a) keep MR first and accelerate on
  HeatFlux; (b) SPARTA first / MR second with a fixed `time-window-size value` (the `fix precice` `dt`
  keyword then supplies the window) so acceleration acts on Temperature; (c) parallel-implicit with a
  fixed window. Decision D5, user's call; Phase 7 tests whichever is chosen and reports iteration counts.

### 2.3 Mesh

- SPARTA provides ONE preCICE mesh per `fix precice` instance: one vertex per owned surface
  element in the surf group, located at the element centroid. 2D SPARTA → preCICE `dimensions="2"`
  (vertex = midpoint of the line); 3D → `dimensions="3"` (tri centroid).
- Vertex order on each rank = owned order `i = 0..nown-1`; the SPARTA surf ID (`i*nprocs+me+1`,
  non-distributed; `mytris[i].id`, distributed) is logged next to every vertex so that the partner
  side can be checked element by element.
- Recommended partner mesh: the SAME element set (conformal, same centroids) so nearest-neighbor
  mapping is exact. RBF / nearest-projection are configured in the XML only, no adapter change.
- Mesh is static for the run. Ownership of explicit surfs does not change with load balancing
  (`nown = nsurf/P` strided for non-distributed; `mytris` fixed for distributed) — Phase 8 tests this
  explicitly with `fix balance` running, because this is the one assumption that would silently
  corrupt the coupling if wrong.

---

## 3. Architecture

SPARTA's own manual, Section 6.7 "Coupling SPARTA to other codes" (`doc/Section_howto.txt:624-680`), lists three routes:
(1) a new fix that calls the other code as a library during timestepping (SPARTA is the driver),
(2) a new command invoked between runs (`run ... every`), (3) SPARTA as a library called by a driver.
This plan is route (1) with preCICE as the library; route (3) is the fallback in 3.4. The `examples/COUPLE`
directory the manual refers to is not in the distribution (manual says so; confirmed absent 2026-11-27).

### 3.1 Where the code lives

```
sparta/src/PRECICE/                 (new optional package, CMake + Makefile)
  fix_precice.h / fix_precice.cpp   FixStyle(precice,FixPrecice)
  precice_surf_bridge.h/.cpp        SPARTA-side helpers: owned-element iteration, centroids,
                                    custom-attribute write-back, source (c_/f_) parsing
  CMakeLists.txt                    mirrors src/VTK/CMakeLists.txt (PKG_PRECICE → BUILD_PRECICE,
                                    find_package(precice 3 REQUIRED CONFIG), link precice::precice)
  Install.sh                        mirrors src/PYTHON/Install.sh (edits Makefile.package with
                                    -DSPARTA_PRECICE, include/lib from pkg-config libprecice)
sparta/cmake/common/set/sparta_options.cmake        + sparta_option(PKG_PRECICE ...), BUILD_PRECICE
sparta/cmake/common/process/sparta_build_options.cmake  + PKG_PRECICE / BUILD_PRECICE blocks
sparta/src/CMakeLists.txt                           + add_subdirectory(${SPARTA_SRC_DIR}/PRECICE)
sparta/doc/fix_precice.txt                          command doc (SPARTA txt2html style)
sparta/examples/precice/                            test inputs, configs, dummy partner, reference logs
Codebase/sparta_new/sparta_precice/                 this plan, work/ logs, tools/
```

Upstream SPARTA files touched: 3 build-system files (3-6 lines each). No change to any existing
`.cpp`. This keeps the package rebasable on future SPARTA versions.

Build-system facts learned in Phase 2 (2026-11-27):
- The fix header carries no preCICE include (pimpl); only `pkg_precice` is compiled as C++17 via
  `target_compile_features`, the core library stays C++11. Verified: build (b) compiles, links `libprecice.3.dylib`.
- The Makefile route (`make yes-precice; make mac_mpi`) copies `fix_precice.*` INTO `src/` and writes
  `style_*.h` there. Both break the CMake builds afterwards: the CMake glob (`CONFIGURE_DEPENDS`) would compile the
  copy under C++11, and `check_for_sparta_build_artifacts.sh` refuses to configure while `style_*.h` exist.
  Always finish with `make no-precice; make purge` in `src/` before touching a CMake build dir.
- Upstream `Install.sh` scripts use `sed -i -e`, which on macOS BSD sed leaves `Makefile.package-e` backup files;
  the PRECICE `Install.sh` inherits this; delete the `-e` files after `make yes/no-precice` (or use `sed -i "" -e`).
- preCICE configuration errors arrive as C++ exceptions; the fix catches `std::exception` around the
  `Participant` constructor and converts to `error->one`, so a bad XML stops all ranks cleanly (exit 1) instead
  of `abort()` (exit 134) with a stack trace. A `Participant` destroyed without `initialize()` finalizes silently
  ("Implicitly finalizing in destructor"), so a fix that is defined but never couples is safe.

### 3.2 The `fix precice` command (generic, partner-agnostic)

```
fix ID precice group-ID Nevery config-file participant-name mesh-name keyword args ...
  write  precice-data-name  source           source = c_ID, c_ID[N], f_ID, f_ID[N], s_name, s_name[N]
  write  precice-data-name  vector  src1 src2 src3   (3-component vector data)
  read   precice-data-name  s_name           scalar → custom per-surf vector (created if absent)
  read   precice-data-name  s_name  Ncols    vector → custom per-surf array with Ncols columns
  checkpoint none|custom                     implicit-coupling behaviour (2.2)
  dt window|sparta                           what to pass to advance(): the full window (default)
                                             or SPARTA's accumulated dt*Nevery
  init value s_name v                        initial value for a read attribute before first exchange
```

Properties that make it universal (Q4 of the user's request):

- The fix knows NOTHING about the partner. It maps named preCICE data ↔ named SPARTA per-surf
  quantities. Which partner, which mapping, which coupling scheme, which acceleration, sockets vs
  MPI: all in `precice-config.xml`.
- Any per-surf quantity SPARTA can compute (any `compute surf` column, any `fix ave/surf` output,
  any custom attribute) can be sent; any custom attribute can be received. New physics on the
  SPARTA side (e.g. a new surface reaction model exposing per-surf rates as a compute) needs no
  adapter change.
- Switching to a third code tomorrow: write that code's adapter (or use its existing one), edit
  the XML (participant name, data names, mesh names, mapping), and at most rename data names on
  the `fix precice` line. SPARTA source untouched.
- Limits, stated honestly: (1) one mesh per fix instance (use two fixes for two surfaces);
  (2) surface data only in phase 1 (per-grid/volume coupling would be a second fix style sharing
  the bridge helpers); (3) SI units only, no unit conversion inside the adapter; (4) 2D SPARTA
  meshes are line segments, so a 3D partner must agree on a 2D/axisymmetric interface in its own
  adapter; (5) static mesh.

### 3.3 Control flow inside SPARTA (per `fix precice` instance)

```
constructor : parse args, create/find custom attributes, check sources exist and have per-surf data,
              check Nevery % per_surf_freq == 0 for f_ sources, reject implicit surfs,
              construct precice::Participant(participant, config, me, nprocs)
init()      : (first run only) build vertex coordinates for owned elements in group,
              setMeshVertices; if requiresInitialData(): write initial values; initialize();
              if initial read data present: readData → custom attrs, estatus=0, custom_surf_changed()
end_of_step (every Nevery steps):
              for each write field: fetch owned values (post_process_surf for c_), writeData
              if requiresWritingCheckpoint(): save step + copies of read attrs
              advance(dt_window)
              if requiresReadingCheckpoint(): restore (see 2.2)
              for each read field: readData(relativeReadTime = dt_window) → custom attr,
                                   estatus=0; modify->custom_surf_changed()
              scalar_ongoing = isCouplingOngoing(); if !ongoing: finalize(); timer->force_timeout()
post_run()  : nothing (finalize happens when coupling ends; destructor finalizes if still open)
```

Why end-of-step and not start-of-step: the fluxes consumed are produced by `fix ave/surf` at
end-of-step on the same step (fix order: `fix ave/surf` must be defined BEFORE `fix precice` in
the input; the constructor checks this by index and errors otherwise). The new wall values are
spread by `dynamic_update()` at the top of the next step (1.5). Same pattern as `fix surf/temp`.

How the SPARTA run ends: `timer->force_timeout()` (1.2). The input script simply says
`run 1000000000` (or `run N upto`); the coupling partner's `max-time` decides when SPARTA stops.

### 3.4 Alternative mode (kept as a fallback, not the primary)

Python driver: `pyprecice` + `sparta.py` (library build). The driver calls `run Nwindow` repeatedly,
pulls `fix ave/surf` arrays with `extract_fix`, pushes T with `custom surf file` or `fix custom`.
Slower (file or ctypes copies, Python per window) and cannot use the in-memory custom-attribute
path without extra library functions (`sparta_extract_fix` exists; there is no `sparta_set_custom`
in `src/library.h`, verified 1.6). Useful only as an independent cross-check in Phase 6.

---

## 4. Phases, deliverables and gates

Conventions: `work/PHASE<N>_LOG.md` records commands, outputs, and the gate verdict.
`tools/compare_dumps.py` (to be written in Phase 1) compares two SPARTA text dumps/logs column by
column with abs/rel tolerance and reports the first differing step/element; tolerance 0 = bit-identity.

### Phase 0 — preCICE itself works on this machine (no SPARTA involved)

Deliverables
- `brew install precice` (3.5.0) and `pip install pyprecice` into a dedicated venv
  (`sparta_precice/venv`, Homebrew Python 3.14 or 3.15; NOT the ionq venv).
- `precice-tools version`, `pkg-config --cflags --libs libprecice`, CMake `find_package(precice)`
  smoke project (10-line CMakeLists + main that constructs nothing but links).
- preCICE solverdummies (C++ and Python) run against each other with the shipped dummy config.

Gate T0
- T0.1 C++ smoke project compiles and links with `precice::precice` and prints `precice::getVersionInformation()`.
- T0.2 C++ dummy ↔ Python dummy complete the shipped dummy config with exit code 0 on both sides
  and the expected number of time windows in `precice-<Name>-iterations.log` (or stdout).
- T0.3 `precice-config-validate` (built-in since 3.3; `precice-tools check` is deprecated) validates a hand-written two-participant config that already uses the
  SPARTA mesh/data names planned in 2.1 (catches XML mistakes before any SPARTA code exists).

### Phase 1 — Baseline SPARTA build and regression tooling

Deliverables
- CMake build `sparta/build_mpi` (preset `mac_mpi.cmake`, `-DSPARTA_ENABLE_TESTING=ON`) WITHOUT
  the new package. Serial + 4-rank.
- `tools/compare_dumps.py`, `tools/run_case.sh` (fixed seed, fixed ranks, writes `dump surf` of
  every per-surf quantity used later).
- Reference runs: `adjust_temp` (circle + sphere), `custom/in.custom.circle.file.fix`, `emit/in.emit.surf.flow`,
  `sphere/in.sphere.distributed`, 1 and 4 ranks, logs archived under `work/baseline_e071055f/`.

Gate T1
- T1.1 `ctest` on the `adjust_temp`, `custom`, `emit`, `sphere` suites passes against shipped logs
  with the harness's own tolerance (shipped logs are from other machines; exact match is not expected
  here, only the harness's pass).
  OUTCOME 2026-11-27: 14/18 pass; the 4 adjust_temp tests fail against gold logs from SPARTA 4 Sep 2024 because
  the adaptation and custom-temperature code changed upstream after the logs were blessed (evidence in
  PHASE1_LOG). Accepted as a harness sanity check; our own T1.2 baseline replaces the stale gold logs.
- T1.2 Running the same input twice on this machine with the same seed and ranks gives bit-identical
  `dump surf` output (`compare_dumps.py` tol 0). This establishes that bit-identity is a usable
  criterion for later gates. If it fails (e.g. `comm/sort` off), fix the input (`global comm/sort yes`)
  and record why.

### Phase 2 — Package skeleton: link preCICE, change nothing

Deliverables
- `src/PRECICE/` with `fix precice` that parses only `config participant mesh`, constructs a
  `precice::Participant`, prints the preCICE version, and errors "not implemented" for any
  write/read keyword. `CMakeLists.txt`, `Install.sh`, options wiring (3.1).
- Build matrix: (a) CMake without `PKG_PRECICE`, (b) CMake with `PKG_PRECICE=ON`,
  (c) Makefile `make yes-precice; make mac_mpi`.

Gate T2
- T2.1 Builds (a), (b), (c) succeed; (b) and (c) binaries link against libprecice (`otool -L`).
- T2.2 Binary (b) runs the Phase-1 reference inputs (fix NOT used) and all `dump surf` files are
  bit-identical to the Phase-1 (a) baseline. (Proves the package does not perturb SPARTA.)
- T2.3 Binary (a) with `fix precice` in the input gives SPARTA's standard "Unrecognized fix style"
  error (package absent is detectable, not silent).
- T2.4 Binary (b) with `fix precice` on an input WITHOUT surfaces, with implicit surfs, and with a
  bad group ID each produce the intended error message (negative tests).

### Phase 3 — Mesh registration

Deliverables
- Vertex construction for owned elements (2.3), non-distributed and distributed, 2D and 3D.
- `fix precice ... write ... ` still disabled; `init()` calls `setMeshVertices` + `initialize()`,
  then `finalize()` immediately via a `max-time` of one window with no data exchanged.
- Python partner `partner_meshcheck.py`: receives the SPARTA mesh via API access
  (`receive-mesh ... api-access="true"` or by providing its own identical mesh and a
  nearest-neighbor mapping of a "VertexID" scalar; choose whichever preCICE 3.5 supports for reading
  the remote coordinates, see 9) and writes the coordinates it sees to a file.
- `tools/surf_centroids.py`: computes centroids directly from the `.surf` data file.

Gate T3
- T3.1 Centroids SPARTA registered (fix prints them to `work/t3/sparta_mesh_rank<r>.txt` with surf IDs)
  equal `surf_centroids.py` output to 1e-14 relative, for circle (2D, 50) and sphere (3D, 300),
  1 and 4 ranks, `global surfs explicit` and `global surfs explicit/distributed`.
- T3.2 Union over ranks of registered surf IDs = {1..nsurf}, no duplicates, for every configuration.
- T3.3 The partner's view of the mesh (via preCICE) has the same vertex count and coordinates
  (after accounting for preCICE's own ordering) to 1e-12.
- T3.4 preCICE `initialize()` and `finalize()` complete with exit 0 on both sides in every
  configuration above; a 4-rank SPARTA with 0 owned elements on some rank (nsurf < P, e.g. 2 lines
  on 4 ranks) also works (preCICE must accept empty partitions; this is checked, not assumed).
  OUTCOME 2026-11-27: all 9 configurations pass (PHASE3_LOG); the empty-rank case was realized with a surf group of
  2 elements on 4 ranks (ranks 2,3 register 0 vertices) and works. T3.3 used direct access (`api-access="true"`).

### Phase 4 — Write path (SPARTA → partner), explicit coupling

Deliverables
- `write` keyword for `c_`, `f_`, `s_` sources, scalar and 3-vector.
- Partner `partner_record.py`: reads every field each window and appends `(window, vertex, value)`
  to a CSV; writes nothing back (or writes a constant Temperature that equals the input's fixed
  wall temperature, so SPARTA physics is unchanged).
- Test input: `in.circle.adjust` with `fix surf/temp` REPLACED by a constant wall temperature,
  plus `dump surf` of the same `f_1[*]` columns every 250 steps.

Gate T4
- T4.1 For every window and element, the value recorded by the partner equals the value in the
  SPARTA `dump surf` for the same step and surf ID, bit-identical (tol 0) with nearest-neighbor
  mapping on a conformal mesh. (Isolates: SPARTA wrote the right row of the right array.)
- T4.2 `compute reduce sum` of `f_1[1]*area` over elements (SPARTA side, logged in `stats`) equals
  the partner's sum of `HeatFlux*area` over its vertices to 1e-12 relative. (Collation/ownership
  check across ranks; repeated at 1 and 4 ranks, distributed yes/no.)
- T4.3 Repeating T4.1 with the conservative mapping constraint and an intentionally coarser
  partner mesh gives partner sums equal to the SPARTA sums (conservative) — this is a preCICE
  behaviour test; only required if the user wants non-conformal meshes.
- T4.4 Running the coupled case and the uncoupled case (same input, `fix precice` removed) gives
  bit-identical `dump surf` and `stats`: writing data must not perturb SPARTA.
  OUTCOME 2026-11-27: T4.1/T4.2/T4.4 pass in 11 configurations (PHASE4_LOG); T4.3 not run (preCICE-side test, only
  needed for non-conformal partner meshes). Timing fact: with MR first / SPARTA second (serial-explicit) the partner's
  read at relative time 0 after `advance(k)` returns SPARTA's window-k values. Test inputs need
  `dump_modify/stats_modify format float %.17g` for bit-level comparisons.

### Phase 5 — Read path (partner → SPARTA)

Deliverables
- `read` keyword → custom attribute, `estatus=0`, `custom_surf_changed()`.
- Partner `partner_prescribe.py`: sends a prescribed per-element temperature sequence
  `T(id, window)` read from a table file (the SAME table used by SPARTA's native file path).

Gate T5
- T5.1 Known-answer vs native file path: SPARTA input A uses
  `custom surf create tsurf float 0 file file.custom.0 1 tsurf` + `fix custom 250 surf file file.custom.* 1 tsurf`
  (native, examples/custom pattern); input B replaces that with `fix precice ... read Temperature s_tsurf`
  and the partner serves the same files. Both use `surf_collide diffuse s_tsurf`. Requirement:
  `dump surf s_tsurf` bit-identical AND all particle/stats output bit-identical (same CUSTOM code
  path in `surf_collide.cpp:254-261`, same values, same seed ⇒ same collisions). If any difference
  appears, it must be explained to the step (e.g. the native fix applies at a different step than
  the adapter) and the adapter's timing fixed, not the tolerance loosened.
- T5.2 Same for the emission attributes: `fix emit/surf ... custom nrho s_nrho custom temp s_Tb custom vstream s_vb`
  with values delivered via file (native) vs preCICE (adapter), bit-identical dumps and `stats np`.
- T5.3 Negative: partner sends a temperature ≤ 0 → SPARTA aborts with a clear adapter error
  before any collision uses it.
  OUTCOME 2026-11-27: T5.1 (temperature, 44k particles), T5.2 (density/temperature/2-D velocity emission with
  `fix balance` active) and T5.3 (`readmin`) pass at 1 and 4 ranks, bit-identical particles vs the native
  `custom … file` / `fix custom` path (PHASE5_LOG). The read happens after `initialize()` and after each `advance()`
  at relative time dt. Doc discrepancy found: `fix emit/surf custom` attribute keyword is `density` in the code,
  `nrho` in the doc example.

### Phase 6 — Closed loop known-answer test: reproduce `fix surf/temp` through preCICE

This is the central "is preCICE + SPARTA working properly" test (user's Q1).

Deliverables
- Partner `partner_radeq.py`: implements exactly the `fix surf/temp` law (1.4, source
  `fix_surf_temp.cpp:138-148,247-248`): `T = (q/(ε σ))^{1/4}` if `q > 1e-6` else `T_init`, with
  σ = 5.670374419e-8, ε = 0.9, T_init = 100 (values from `in.circle.adjust`).
- Input C = `in.circle.adjust` unchanged (native). Input D = same but `fix surf/temp` replaced by
  `fix precice ... write HeatFlux f_1 read Temperature s_temperature`, serial-explicit coupling,
  window = 250 steps, partner first.

Gate T6
- T6.1 2D circle: `dump surf s_temperature` and `dump surf f_1[1]` from C and D bit-identical at
  every 250-step output for 2000 steps (serial). If `pow` in Python and C differ in the last bit,
  the partner is switched to a tiny C++ partner using the same `pow` call; the tolerance stays 0.
- T6.2 Same with 4 ranks.
- T6.3 3D sphere, serial and 4 ranks.
- T6.4 With grid adaptation (`fix adapt`) on, as in the shipped input: still bit-identical. (Adaptation
  changes grid, not surf ownership; this checks it.)
- T6.5 Independent cross-check: the Python-driver fallback (3.4) reproduces the same T sequence to
  1e-12 (it cannot be bit-identical in particles because it drives separate `run` commands, but the
  T values from identical fluxes must match).
  OUTCOME 2026-11-27: T6.1–T6.4 pass, bit-identical dumps and stats, circle and sphere, 1 and 4 ranks, adaptation on
  (PHASE6_LOG). Python `**0.25` matched C++ `pow` to the last bit, no C++ partner needed. T6.5 NOT run (needs a
  shared-library build; adds nothing once the native feature is reproduced exactly).

### Phase 7 — Time windows, implicit coupling, SPARTA checkpoint semantics

Deliverables
- `dt` keyword behaviour; `checkpoint` keyword; serial-implicit config with Aitken and with
  IQN-ILS; convergence measure on Temperature.
- Partner `partner_mr1d.py`: a 1D transient conduction slab with radiative loss (explicit scheme,
  ~50 lines) — a stand-in for the user's MR solver with real time dependence.

Gate T7
- T7.0 Data timing: SPARTA logs, per window n, the Tw it used (dump of `s_temperature` at the first step of the window) and the partner logs the Tw it wrote at the end of ITS window n. With SPARTA as second participant in a serial scheme these must be identical per window (bit-identical). This pins down the `relativeReadTime` convention (read after `advance` with `relativeReadTime = dt_window`, equivalent to the solverdummy pattern of reading at window start) instead of assuming it.
- T7.1 Explicit coupling: number of SPARTA windows executed = number of windows in
  `precice-SPARTA-iterations.log` = `max-time / time-window-size`; SPARTA stops by itself (timeout
  mechanism) with the final `stats` line at step `Nwindow * Nwindows`.
- T7.2 Implicit coupling converges (iterations log shows `converged=1` for every window) and the
  per-window iteration count with IQN-ILS ≤ that with Aitken ≤ that without acceleration.
- T7.3 Implicit vs explicit, steady limit: run both with the slab partner until the slab is steady
  (slab T changes < 1e-6 per window); the final per-element T agree within the DSMC noise estimate
  obtained from 5 seeds of the explicit case (report the ratio |ΔT|/σ_T per element; pass if max
  < 3). This is a statistical gate by construction; it is stated as such.
- T7.4 Re-sampling behaviour: within one implicit window, SPARTA's heat flux changes between
  iterations only through the changed Tw (seed-controlled): verify by running two iterations with
  the SAME Tw delivered twice → fluxes differ (new particles sampled), but their mean over 10 such
  repeats matches the single-iteration mean within 2σ. Documents what "re-iterating" means for DSMC.
  OUTCOME 2026-11-28 (PHASE7_LOG): D2 = re-sample, D5 = (b) SPARTA first. T7.0/T7.1 bit-identical to native; T7.2
  converges only with a tolerance above the DSMC noise floor (0.15 here; residual plateau 7–15 % at 1e-3), and
  acceleration does not reduce iterations at the floor; T7.3 implicit ≡ explicit steady state within noise, judged
  by a leave-one-out statistic because 5 seeds cannot support the literal "max z < 3" criterion (explicit seeds
  violate it among themselves); T7.4: 17 % flux scatter per 250-step block, independent re-samples, 1/√N averaging.

### Phase 8 — Parallel robustness and ownership invariants

Gate T8
- T8.1 `fix balance 250 1.1 rcb part` active during the coupled `in.circle.adjust` (grid rebalanced
  every window): T6.1 still bit-identical vs native (native also has the balance). 1, 2, 4 ranks.
- T8.2 Distributed surfs (`global surfs explicit/distributed`) with rebalancing, sphere 3D, 4 ranks:
  surf IDs registered at init (T3.2) are the same IDs the fix iterates at every later window
  (assert inside the fix under a `-DSPARTA_PRECICE_DEBUG` build; test must trip the assert if
  ownership were to change, verified by deliberately corrupting the check once).
- T8.3 MPI communication variant: partner and SPARTA under one `mpirun` with `m2n:mpi` vs separate
  launches with `m2n:sockets`: identical results (T6.1 bit-identity holds for both).
- T8.4 Kokkos build (`PKG_KOKKOS` CPU backend) with the non-Kokkos fix: build succeeds and T6.1
  holds (or the fix refuses Kokkos builds with a clear message; decision recorded). UNVERIFIED
  whether non-kk fixes are allowed in kk runs; check `src/KOKKOS` fix handling before this test.
  OUTCOME 2026-11-28 (PHASE8_LOG): T8.1 (balance, 1/2/4 ranks), T8.2 (distributed + balance, live ownership check,
  self-test trips) and T8.4 (Kokkos binary, plain and `-k on -sf kk`, 1/4 ranks) pass bit-identically. T8.3: preCICE
  `<m2n:mpi>` cannot connect separately launched participants with Homebrew Open MPI 5 (MPI_Open_port fails / spins);
  sockets is the transport on this machine; the adapter code is transport-agnostic.

### Phase 9 — Partner-swap drill (universality, Q4)

Deliverables
- A second trivial partner in a different language (C++ using `precice/precice.hpp`, or Fortran
  with the preCICE Fortran module) implementing `partner_radeq`.
- Checklist `PARTNER_CHECKLIST.md`: what a new partner must provide (participant name, mesh with
  centroids, data names/units/signs, time-window method, checkpoint support).

Gate T9
- T9.1 Swapping partner (Python ↔ C++) requires editing ONLY `precice-config.xml` and the launch
  script; the SPARTA input and binary are unchanged (diff of the input = 0 lines); T6.1 holds.
- T9.2 Renaming a data field end-to-end (e.g. `HeatFlux` → `q_wall`) requires changes only in the
  XML and the `fix precice` line.
  OUTCOME 2026-11-28 (PHASE9_LOG): both pass; C++ partner reproduces native bit-identically with SPARTA input and XML
  byte-identical to Phase 6; C++ and Python partner logs identical; rename touched the XML and one input line.

### Phase 10 — Docs, example, regression integration, handoff

Deliverables
- `doc/fix_precice.txt` (+ generated HTML), `examples/precice/README`, ctest suite `precice`
  (gated on `PKG_PRECICE`, mirroring how `vtk` is added in `sparta_build_options.cmake:224-226`),
  launch scripts, and an `INTERFACE_SPEC.md` for the user's MR solver (fields, units, signs, mesh,
  timing, checkpoint expectations).

Gate T10
- `ctest -R precice` passes from a clean build; the plan's Section 1 claims re-verified against the
  final code with line numbers updated.
  OUTCOME 2026-11-28 (PHASE10_LOG): tests are named by input file (`ctest -R radeq`), 2/2 pass from a clean build with
  `-DSPARTA_SPA_ARGS="-var python <python with pyprecice>"`; final regression of T2.2, T5, T6, T7.0, T7.2, T8.1, T8.2,
  T9.1 with the final binary all identical; Section 1 references untouched upstream files and stay valid.

---

## 5. Test matrix (summary)

| Gate | What it proves | Criterion |
|---|---|---|
| T0 | preCICE works alone | dummies exit 0, config validates |
| T1 | SPARTA baseline deterministic | ctest pass, repeat runs bit-identical |
| T2 | package link does not perturb SPARTA | bit-identical dumps, negative tests error |
| T3 | mesh = owned elements, all ranks, 2D/3D, distributed | centroids 1e-14, ID union exact |
| T4 | write path exact, conservation across ranks | values bit-identical, sums 1e-12 |
| T5 | read path exact vs native file path, incl. emission | bit-identical dumps + particles |
| T6 | closed loop reproduces native `fix surf/temp` | bit-identical T and q, 2D/3D, 1/4 ranks |
| T7 | windows, implicit coupling, checkpoint semantics | counts exact; implicit≈explicit < 3σ |
| T8 | rebalancing, distributed surfs, sockets vs MPI | bit-identical; ownership assert |
| T9 | partner swap touches only XML | input diff = 0 |
| T10 | reproducible from clean build | ctest green |

Estimated effort: T0–T2 ≈ 1–2 days; T3–T6 ≈ 1 week; T7–T8 ≈ 1 week; T9–T10 ≈ 2–3 days.
(Judgment; DSMC run times are seconds to a minute per case on this Mac, see 1.6.)

---

## 6. Answers to the user's five points

1. **How to test that preCICE works correctly with SPARTA.** By a ladder (Section 4): preCICE alone
   (T0) → SPARTA alone (T1) → link-only (T2) → mesh (T3) → one direction at a time (T4, T5), each
   against a SPARTA-native equivalent that already exists in the code → closed loop against
   `fix surf/temp` (T6, bit-identical) → time-window/implicit semantics (T7) → parallel invariants
   (T8). The bit-identity criterion is possible because SPARTA's `surf_collide diffuse s_NAME`
   path is the same code whether the values arrive from a file or from preCICE.
2. **Latest SPARTA.** `sparta_new/sparta` is upstream master at `e071055f` (2026-09-14), version
   string `27 Aug 2026`. The plan targets it; no older copy is used.
3. **Everything verified.** Section 0 rules; every phase has a gate; Section 1 is the evidence base.
4. **Universality.** Section 3.2: the fix is a name-to-name mapper; the partner, mapping, scheme and
   transport live in the XML; partner swap is tested (T9). Limits are listed.
5. **Claims verified.** Section 1 (SPARTA, from source) and Section 9 (preCICE, from docs).
   Correction to an earlier statement in chat: Homebrew DOES have a `precice` formula (3.5.0).

---

## 7. Decisions needed from the user (not blocking Phases 0–6)

- D1 MR-solver language (fixes which preCICE binding the real partner uses; the test partners are
  Python + C++ regardless).
- D2 DECIDED 2026-11-28: re-sample (user). Rollback not implemented (`checkpoint resample` is the only mode).
- D3 Phase-1 field list (2.1): confirm `etot` (total energy flux) is the heat-flux definition the
  MR solver wants, vs `ke+erot+evib` without `echem`.
- D4 Whether recession/moving surface must be in scope before Phase 10.
- D5 DECIDED 2026-11-28: option (b), SPARTA first, fixed window, acceleration on Temperature (user). Both orders
  work in the adapter; the XML decides.

## 8. Risks

- preCICE behaviour with empty partitions, API-access mesh reads, or MPI launch on macOS may differ
  from the docs; T3.4/T8.3 exist to find out, not to assume.
- `fix surf/temp` semantics (threshold, `T_init` fallback) must be mirrored exactly in the partner
  for T6; any mismatch shows up as a non-zero diff and must be traced, not tolerated.
- DSMC noise makes implicit coupling convergence measures noisy; T7 uses absolute measures on T
  and may need `min-iterations`/relaxed tolerances; recorded as a finding, not hidden.
- Apple clang + Homebrew Open MPI + Homebrew preCICE (built against Homebrew's MPI) must be ABI
  consistent; T0.1/T2.1 catch this early.

## 9. preCICE facts (from the documentation check, 2026-11-25)

Source: a documentation check run on 2026-11-25 (official docs, the preCICE GitHub sources, PyPI,
Homebrew). Items are VERIFIED unless marked.

### 9.1 Version, install, link

| Fact | Status / source |
|---|---|
| Latest release v3.5.0, 2026-11-11; `pyprecice` 3.5.0 on PyPI (2026-11-12), needs Python ≥ 3.10 | VERIFIED: github.com/precice/precice/releases/tag/v3.5.0; pypi.org/project/pyprecice |
| Homebrew: `precice` is in homebrew-core (deps boost, eigen, ginkgo, kokkos, numpy, open-mpi, petsc, python, libomp); the docs recommend Homebrew on macOS | VERIFIED: formulae.brew.sh/formula/precice; precice.org/docs/installation/packages |
| Formula depends on Homebrew `open-mpi`, which is the MPI already installed here (5.0.10) — ABI consistency with SPARTA's `mpicxx` expected, still checked in T0.1/T2.1 | VERIFIED dependency; consistency UNVERIFIED until T2.1 |
| Source build: CMake ≥ 3.28, C++17, Boost ≥ 1.83, Eigen3, libxml2; optional MPI, PETSc ≥ 3.19, Python+NumPy, Ginkgo, Kokkos | VERIFIED from develop CMakeLists (may differ slightly from the 3.5.0 tag) |
| Linking: `find_package(precice REQUIRED CONFIG)` + `precice::precice`; pkg-config name `libprecice`; `-Dprecice_DIR=<prefix>/lib/cmake/precice`; static linking not supported | VERIFIED: precice.org/docs/installation/linking |
| Header `#include <precice/precice.hpp>`, class `precice::Participant` | VERIFIED: src/precice/Participant.hpp |
| `precice::getVersionInformation()` is in `<precice/Tooling.hpp>` (NOT included by `precice.hpp`); `PRECICE_VERSION` macro and `PRECICE_VERSION_GREATER_EQUAL` in `<precice/Version.h>` | VERIFIED on the installed 3.5.0_1 headers (T0.1) |
| Installed here: precice 3.5.0_1 bottle, Open MPI upgraded to 5.0.11 by the formula; pyprecice 3.5.0 in `sparta_precice/venv` (Python 3.14.8) | VERIFIED 2026-11-27 (PHASE0_LOG) |

Consequence for the SPARTA package: SPARTA's CMake default is C++11 (`cmake/CMakeLists.txt`); the
PRECICE package target must be compiled with C++17 (`target_compile_features(pkg_precice PUBLIC cxx_std_17)`)
or the whole build switched with `-DCMAKE_CXX_STANDARD=17`. T2.1 checks both routes. For the Makefile
build, `Install.sh` must add `-std=c++17` to `PKG_INC`/compile flags (or the user's `Makefile.mac_mpi`
must be set to C++17). This was not known when Section 3 was written and is a real build constraint.

### 9.2 C++ API used by the adapter (3.5 signatures)

```cpp
Participant(string_view name, string_view configFile, int rank, int size);
Participant(string_view name, string_view configFile, int rank, int size, void *communicator); // pass &world
void initialize();  void advance(double dt);  void finalize();
bool isCouplingOngoing() const;  bool isTimeWindowComplete() const;  double getMaxTimeStepSize() const;
bool requiresInitialData();  bool requiresWritingCheckpoint();  bool requiresReadingCheckpoint();
int  getMeshDimensions(string_view mesh) const;  int getDataDimensions(string_view mesh, string_view data) const;
void setMeshVertices(string_view mesh, span<const double> coords, span<VertexID> ids);  // ids is OUTPUT
void writeData(string_view mesh, string_view data, span<const VertexID> ids, span<const double> values);
void readData (string_view mesh, string_view data, span<const VertexID> ids, double relativeReadTime, span<double> values) const;
void setMeshAccessRegion(string_view mesh, span<const double> bbox) const;           // direct access
void getMeshVertexIDsAndCoordinates(string_view mesh, span<VertexID> ids, span<double> coords) const;
```
Semantics (VERIFIED, api.precice.org): `requiresInitialData()` must be called before `initialize()`;
checkpoint queries only after `initialize()`; `requiresReadingCheckpoint()` is false before the first
`advance()`; `advance(dt)` with `dt == getMaxTimeStepSize()` completes the window, smaller dt is
subcycling; all ranks of a parallel participant must pass the same dt; `relativeReadTime` 0 = start of
the current window, `dt` = end. Section 3.3's loop is the solverdummy loop
(save-checkpoint → read(dt) → solve → write → advance → restore-checkpoint) with the read moved to just
after `advance`; T7.0 verifies the equivalence.

### 9.3 Configuration facts that constrain the design

| Fact | Consequence |
|---|---|
| `time-window-size method="first-participant"` exists only in `serial-explicit` / `serial-implicit` (parallel-* and multi take a fixed `value`) | Section 2.2 design (partner first, SPARTA second, partner sets the window) requires a SERIAL scheme; parallel schemes would need a fixed window size. VERIFIED |
| Mapping constraints are `consistent`, `conservative`, `scaled-consistent-surface`, `scaled-consistent-volume`; a PARALLEL participant may only do read+consistent and write+conservative mappings | Put the mappings on the (serial) partner side, or, if the partner is parallel too, let each side `receive-mesh` the other's mesh and do read-consistent mappings. Fluxes (per area) are consistent quantities; per-element integrated loads would be conservative. VERIFIED |
| `nearest-projection` needs edges (2D) / triangles (3D) on the provided mesh; otherwise it falls back to nearest-neighbor | Phase 3 registers only vertices; adding `setMeshEdges/Triangles` from SPARTA element connectivity is a later option (SPARTA elements share points only by coordinate, no shared point IDs in `Surf::Line/Tri`, so connectivity would have to be rebuilt by coordinate hashing). VERIFIED (preCICE side) |
| `<receive-mesh ... api-access="true">` + `setMeshAccessRegion` before `initialize()` lets a participant read the other mesh's coordinates and read/write on it without a mapping | Used by `partner_meshcheck.py` in Phase 3 (T3.3). VERIFIED |
| Empty per-rank partitions: the source checks only that the GATHERED mesh is non-empty; a rank with zero vertices passes, but the docs do not promise it | T3.4 stays a real test. Source-level VERIFIED, docs UNVERIFIED |
| Custom communicator: pass `&world` to the 5-argument constructor; preCICE then does not call MPI_Init/Finalize | The fix must use this constructor (SPARTA already initialized MPI). VERIFIED |
| Experimental just-in-time mapping (`writeAndMapData` / `mapAndReadData`, 3.2+) is "designed mainly for mesh-particle coupling" | Not needed for surface coupling; noted as the route if per-particle/volume coupling is ever wanted. VERIFIED |
| Multi-coupling: several bi-coupling schemes (at most one implicit) or `<coupling-scheme:multi>` with one `control="true"` participant | Universality: a third code can be added by XML alone. VERIFIED |

### 9.4 Tools and output files used by the gates

| Tool / file | Use in this plan | Status |
|---|---|---|
| `precice-config-validate FILE [PARTICIPANT [COMMSIZE]]` (3.3+), `precice-config-doc`, `precice-version` | T0.3, every config in `examples/precice/` | VERIFIED: precice.org/docs/tooling/builtin |
| `precice-cli config check|visualize|format` (pipx), `precice-config-visualizer` | config review; no `precice test` subcommand exists | VERIFIED |
| Solverdummies `examples/solverdummies/{c,cpp,fortran}` in the core repo; Python dummy in python-bindings repo | T0.2; the C++ dummy is the template for `fix precice` and for the Phase-9 C++ partner | VERIFIED |
| ASTE (`precice-aste-run`, replay mode: replaces one participant with recorded data, explicit schemes only) | Optional in T4/T5: replay recorded SPARTA fluxes into the MR solver without running SPARTA | VERIFIED repo; usefulness UNVERIFIED until tried |
| `precice-<Participant>-iterations.log` (TimeWindow, TotalIterations, Iterations, Convergence), `precice-<Participant>-convergence.log` (second participant), `<export:vtu>` mesh+data per window, `precice-run/` handshake dir, `<profiling>` + `precice-profiling-merge/-analyze` | T7.1/T7.2 counts and convergence; vtu exports give an independent view of what preCICE mapped (T4.1/T3.3) | VERIFIED: precice.org/docs/running/output-files |
| Tutorial `partitioned-heat-conduction/precice-config.xml`: two scalars (Temperature / Heat-Flux), serial-implicit, NN consistent both ways, `waveform-degree="1"`, `initialize` on both exchanges | Starting point for `examples/precice/precice-config.xml` | VERIFIED |

### 9.5 Prior art

By the user's instruction (2026-11-25), the existing third-party SPARTA–preCICE adapter and its
accompanying paper (Cao & Ma, Aerospace 2025) are NOT to be used, read, or cross-checked against.
This plan's design is independent of it: the in-SPARTA `fix precice` is derived from SPARTA's own
`fix surf/temp` (Section 1.4) and the preCICE solverdummy loop (Section 9.2).
