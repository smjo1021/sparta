# Phase 8 log — parallel robustness and ownership invariants

Date: 2026-11-27/28. Gate T8: PASSED for T8.1, T8.2, T8.4; T8.3 (MPI transport) NOT ACHIEVABLE in this environment,
documented below. Plan §4 Phase 8. Artifacts `../phase8/`.

## Code (package `sparta/src/PRECICE/`, uncommitted)

- Runtime ownership check (always on, cost nvert integer compares per window): `build_mesh()` stores the surf ID
  behind every registered vertex (`surfids[]`); `check_ownership()` at the start of every exchange re-derives the ID
  from the live owned layout (`vertex_surf_id(k)`: `lines/tris[me+i*nprocs].id` or `mylines/mytris[i].id`) and aborts
  on any mismatch or if `surf->nown < nvert`. The meshfile dump now prints the stored IDs.
- `-DSPARTA_PRECICE_SELFTEST` (test builds only, `build_mpi_precice_selftest`): rank 0 corrupts `surfids[0]` at the
  first window so the check can be shown to trip.

## T8.1 — `fix balance 250 1.1 rcb part` during the closed loop (circle, explicit surfs): PASS

Phase-6 twins plus the balance line in both inputs (`diff` native/coupled still = 2 lines). 1, 2 and 4 ranks:
850 dump values and 9 stats rows identical each (`phase8/t8_matrix.log`). Rebalancing the grid every window does
not change which rank owns which surf element, and the coupled run stays bit-identical to native.

## T8.2 — distributed surfs + rebalancing, sphere 3D, 4 ranks, ownership check live: PASS

`global surfs explicit/distributed` + `fix balance` in both twins: 5100 dump values and 9 stats rows identical;
the ownership check never tripped over 8 windows. Self-test: the corrupted binary aborts at the first window with
`ERROR: Fix precice: owned surf elements changed since the preCICE mesh was registered (ownership check failed)`
(exit 1, 4 ranks, before any exchange). So the check is live and sensitive, and in real runs the invariant holds.

## T8.3 — `<m2n:mpi>` transport vs sockets: NOT ACHIEVABLE here (environment), sockets is the transport

- `precice-config-validate` accepts the config but warns: "preCICE was compiled with OpenMPI and configured to use
  <m2n:mpi />, which can cause issues in connection build-up. Consider switching to sockets".
- Attempt 1 (partner started as a plain process): partner `initialize()` fails in `MPI_Open_port` with
  `MPI_ERR_INTERN` (Open MPI 5 singleton has no runtime to publish a port); SPARTA ranks block in connection build-up.
- Attempt 2 (partner under its own `mpirun -np 1`): no error, but both sides spin in the intra/inter-comm connection
  (SPARTA ranks at 100 % CPU for 5 min) and never connect. Killed; `mpirun`'s children outlive the `alarm` wrapper and
  had to be killed by name (`prterun`).
- Conclusion: with Homebrew Open MPI 5.0.11 on macOS, preCICE's MPI-ports transport does not establish a connection
  between separately launched participants. All other gates used `<m2n:sockets>`, which worked every time, including
  4 SPARTA ranks + 1 partner process. On a cluster `m2n:mpi` may work (it needs the MPI runtime's port/name service);
  the adapter is transport-agnostic (nothing in `fix_precice.cpp` depends on it), so this is a configuration choice.

## T8.4 — Kokkos build with the non-Kokkos fix: PASS

- `build_kokkos_precice` (preset `kokkos_mpi_only`, C++20, `PKG_KOKKOS=ON PKG_PRECICE=ON`, Homebrew C AND C++
  compilers passed explicitly: the preset enables the C language, and Anaconda's `mpicc` shadows Homebrew's), binary
  `spa_kokkos_mpi_only` (8.4 MB), in-tree Kokkos compiled, ~15 min with -j4.
- Circle twins run with that binary, 1 and 4 ranks: plain mode (no `-k on`) and Kokkos mode (`-k on t 1 -sf kk`):
  coupled vs native of the SAME binary and flags → 850 dump values and 9 stats rows identical in all 4 cases.
  Kokkos mode uses different particle streams than plain mode (25 067 vs 25 144 particles at np=1), as expected
  for Kokkos-style collide/move; that is a property of SPARTA's Kokkos styles, not of the adapter.
- The non-Kokkos `fix precice` therefore works inside a Kokkos run (SPARTA syncs host data for non-kk fixes);
  no refusal needed.

## Lessons

- `alarm` on the `mpirun` wrapper does not kill the ranks on macOS (`prterun` children survive); kill by name.
- Three SPARTA binaries now exist: `build_mpi` (no package), `build_mpi_precice`, `build_kokkos_precice`
  (+ `build_mpi_precice_selftest`, test only).
