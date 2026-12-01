# Phase 3 log — mesh registration

Date: 2026-11-27. Gate T3: PASSED (T3.1–T3.4, 9 configurations). Plan §4 Phase 3. Artifacts under `../phase3/`.

## Code (package `sparta/src/PRECICE/`, uncommitted)

- `fix_precice.cpp`: `init()` (first run only) → `build_mesh()` → `setMeshVertices` → optional per-rank mesh dump
  (`meshfile prefix` keyword: lines `vertexID surfID x y [z]`, 17 digits) → `requiresInitialData()` guard (errors,
  since writing is not implemented) → `initialize()`. `end_of_step()` every Nevery: `advance(getMaxTimeStepSize())`;
  when `isCouplingOngoing()` turns false: `finalize()`, message, `timer->force_timeout()` (run stops at the next step check).
- `build_mesh()`: one vertex per owned element in the surf group; owned index i ↔ `lines/tris[me + i*nprocs]`
  (non-distributed) or `mylines/mytris[i]` (distributed); vertex = midpoint (2D) / mean of corners (3D);
  checks preCICE mesh dimension == `domain->dimension`; errors if the group has no elements globally.
- Header: `firstflag, dimension, meshfile, nvert, ivert[], vertexids[], coords[]`, `build_mesh()`.

## Test setup

- Configs `phase3/config/precice-config-mesh{2,3}d.xml`: SPARTA provides `SPARTA-Mesh`; partner `Probe` receives it with
  `api-access="true"` (direct access, no partner mesh, no mapping) and writes a dummy scalar `Probe` on it; serial-explicit,
  2 windows of 1.0, exchange Probe→SPARTA (SPARTA declares `read-data` but never reads). Both validate for both participants.
- Partner `partners/partner_meshcheck.py` (pyprecice 3.5.0): `set_mesh_access_region(huge bbox)`, `initialize`,
  `get_mesh_vertex_ids_and_coordinates` → `partner_mesh.txt`, writes zeros each window, advances to the end.
- Inputs `phase3/cases/{circle,sphere}/in.{explicit,distributed}` = the Phase-1 adjust_temp inputs with the fix added
  (`fix pc precice all 250 precice-config.xml SPARTA SPARTA-Mesh meshfile mesh`) and `run 100000` (the coupling stops the
  run); `in.group2` = circle with `group g2 surf id 1 2` so that on 4 ranks only ranks 0 and 1 own a group element.
- Launcher `phase3/run_t3.sh` (partner background + SPARTA foreground in one fresh dir), matrix driver
  `phase3/run_t3_matrix.sh`, checker `phase3/check_t3.py` (uses `tools/surf_centroids.py`, an independent parser of the
  `.surf` file).

## Results (`phase3/t3_matrix.log`, `T3 MATRIX FAIL=0`)

| case | surfs | ranks | vertices per rank | T3.1 max centroid diff | T3.2 IDs | T3.3 partner view | exits |
|---|---|---|---|---|---|---|---|
| circle 2D, 50 lines | explicit | 1 | 50 | 0 | 1..50 exact | 50, diff 0 | 0/0 |
| circle | explicit | 4 | 13/13/12/12 | 0 | exact | 50, diff 0 | 0/0 |
| circle | distributed | 1 | 50 | 0 | exact | 50, diff 0 | 0/0 |
| circle | distributed | 4 | 13/13/12/12 | 0 | exact | 50, diff 0 | 0/0 |
| sphere 3D, 300 tris | explicit | 1 | 300 | 5.6e-17 | 1..300 exact | 300, diff 0 | 0/0 |
| sphere | explicit | 4 | 75×4 | 5.6e-17 | exact | 300, diff 0 | 0/0 |
| sphere | distributed | 1 | 300 | 5.6e-17 | exact | 300, diff 0 | 0/0 |
| sphere | distributed | 4 | 75×4 | 5.6e-17 | exact | 300, diff 0 | 0/0 |
| circle, group ids {1,2} | explicit | 4 | 1/1/0/0 | 0 | {1,2} exact | 2, diff 0 | 0/0 |

- T3.4: every run: SPARTA exit 0, partner exit 0, "coupling finished at step 500, stopping run" (2 windows × 250 steps),
  partner "finished after 2 windows". The zero-vertex ranks (2 and 3 in the group2 case) initialize/advance/finalize
  without error: preCICE accepts empty per-rank partitions in practice (source-level check only, docs silent; plan §9.3).
- T3.1 note: the 3D centroid differs from the Python reference by at most 5.6e-17 absolute (≈3e-15 relative, one ulp of
  the ~0.02 m coordinates), the 2D midpoint by 0. Within the stated 1e-14 relative tolerance; cause not investigated
  (both compute (p1+p2+p3)/3 from the same file values; a last-bit rounding difference between clang's C++ and CPython).
- T3.3 was done with direct access (`api-access="true"`), so what the partner sees is preCICE's own copy of the
  registered mesh, with no mapping in between.

## Observations for later phases

- Ownership split on 4 ranks is the strided 13/13/12/12 (circle) and 75×4 (sphere) in BOTH surf modes; Phase 8 will
  check that it does not change under `fix balance`.
- The run is stopped by `timer->force_timeout()` exactly at the end of the last window; `stats` and `Loop time` show
  500 steps although the input said 100000. A `run N` shorter than the coupling would leave preCICE un-finalized
  until the destructor (implicit finalize) — acceptable, but the partner would then block; document in Phase 10.
