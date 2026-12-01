# Phase 4 log — write path (SPARTA → partner), explicit coupling

Date: 2026-11-27. Gate T4: PASSED (T4.1, T4.2, T4.4; T4.3 not required, see below). Plan §4 Phase 4. Artifacts `../phase4/`.

## Code (package `sparta/src/PRECICE/`, uncommitted)

- `write <data> <source>` and `write <data> vector <src1> <src2> [<src3>]` (vector = `dimension` components);
  source = `c_ID`, `c_ID[N]`, `f_ID`, `f_ID[N]`, `s_name`, `s_name[N]`. Checks mirror `fix surf/temp`
  (per-surf flag, vector/array shape, column range, `Nevery % per_surf_freq == 0`), plus: the source fix must be
  defined before `fix precice` (so it has run within the step), and `getDataDimensions(mesh,data)` must equal the
  number of sources. Compute sources: `addstep()` scheduling (as fix ave/surf does), `clearstep_compute()` before
  fetching, `post_process_surf()` to collate. Values are copied in vertex order (`ivert[k]` → owned index) and sent
  with `writeData` before `advance`.
- Header: `Source`, `WriteField`, `nwrite`, `wfields`, `parse_source/check_source/fetch_source/write_fields`.

## Test setup

- Inputs `phase4/cases/{circle,sphere}/in.{coupled,coupled.distributed,uncoupled}`: the adjust_temp cases with the
  radiative wall replaced by a constant 300 K diffuse wall, `compute 1 surf all all etot press shx shy [shz] mflux`,
  `compute 2 surf all all etot norm flow` (flux × area inside SPARTA), both through `fix ave/surf ... 1 250 250 ... ave one`,
  `compute qsum reduce sum f_2` in `stats`, `dump surf ... id f_1[*] f_2` every 250 steps,
  **`dump_modify format float %.17g` and `stats_modify format float %.17g`** (SPARTA's default 6-digit `%g` output
  made the first comparison fail at 1e-6; this is a test-input matter, not an adapter one).
  Fix line: `fix pc precice all 250 precice-config.xml SPARTA SPARTA-Mesh write HeatFlux f_1[1] write Pressure f_1[2]
  write Shear vector f_1[3] f_1[4] [f_1[5]] write MassFlux f_1[5|6] write HeatFlow f_2 meshfile mesh`; `run 100000`,
  coupling (4 windows) stops the run at step 1000; uncoupled twin = same input without the fix line, `run 1000`.
- Configs `phase4/config/precice-config-{access,mesh}{2,3}d.xml` (all validate): serial-explicit, MR first, SPARTA
  second, 4 windows, 5 exchanges SPARTA→MR. `access`: MR reads directly on SPARTA-Mesh (api-access, no mapping);
  `mesh`: MR provides a conformal MR-Mesh at the same centroids (from `tools/surf_centroids.py`) and reads through a
  nearest-neighbor consistent mapping.
- Partner `partners/partner_record.py`: after each `advance` reads every field at relative time 0 and records
  `window x y [z] values` with 17 digits. Checker `phase4/check_t4.py`: maps each partner vertex to the surf element
  with that centroid (independent parse of the `.surf` file, 1e-12 key), compares with the SPARTA dump row at step
  `window*250` column by column with `x != y` (exact), and computes Σ HeatFlux·area with independently computed
  areas (line length / triangle area).

## Results (`phase4/t4_matrix.log` + the first run `run_access_np1`)

| case | surfs | ranks | partner mode | rows | T4.1 bit-identical | T4.2 Σq·A vs c_qsum (rel) | Σ HeatFlow vs c_qsum |
|---|---|---|---|---|---|---|---|
| circle 2D | explicit | 1 | access | 200 | yes | ≤ 2.0e-16 | 0 |
| circle | explicit | 4 | access | 200 | yes | ≤ 2e-16 | 0 |
| circle | explicit | 1 | mesh (NN) | 200 | yes | ≤ 2e-16 | 0 |
| circle | explicit | 4 | mesh (NN) | 200 | yes | ≤ 2e-16 | 0 |
| circle | distributed | 4 | access | 200 | yes | ≤ 2e-16 | 0 |
| circle | distributed | 4 | mesh (NN) | 200 | yes | ≤ 2e-16 | 0 |
| sphere 3D | explicit | 1 | access | 1200 | yes | ≤ 2e-16 | 0 |
| sphere | explicit | 4 | access | 1200 | yes | ≤ 2e-16 | 0 |
| sphere | explicit | 1 | mesh (NN) | 1200 | yes | ≤ 2e-16 | 0 |
| sphere | explicit | 4 | mesh (NN) | 1200 | yes | ≤ 2e-16 | 0 |
| sphere | distributed | 4 | mesh (NN) | 1200 | yes | ≤ 2e-16 | 0 |

- Every run: SPARTA exit 0, partner exit 0, 4 windows, run stopped at step 1000 by the coupling.
- Window ↔ step: the partner's read at relative time 0 right after its `advance(k)` returns SPARTA's values of
  step `k*250` (serial-explicit, MR first, SPARTA second). Verified for all 4 windows in every run (any offset would
  have failed the exact comparison). This settles the T7.0 timing question for the explicit scheme.
- T4.2 doubles as an area-normalization check: Σ(flux × independent area) equals SPARTA's internal norm-flow sum to
  ≤ 2e-16 in 2D (line lengths) and 3D (triangle areas), i.e. the adapter sends exactly the per-area fluxes SPARTA
  computes, and SPARTA's area convention matches the surf file geometry.
- T4.4 (coupled vs uncoupled twin, circle and sphere, 1 and 4 ranks): dumps bit-identical (250 / 1500 rows), all
  numeric stats rows identical including the 17-digit `c_qsum`. The only textual difference in the stats block is the
  fix's own "coupling finished" message. Writing data does not perturb SPARTA.
- T4.3 (conservative mapping onto a coarser partner mesh) was not run: it tests preCICE, not the adapter, and is
  only needed if non-conformal partner meshes are chosen later (plan §4). Still open by design.

## Mistakes caught by the gate (none in the adapter)

1. A one-value `compute surf` is a one-column per-surf ARRAY (`size_per_surf_cols = ntotal`), so `fix ave/surf ... c_2`
   errors ("does not calculate a per-surf vector"); use `c_2[1]`. The SPARTA abort left the partner blocked in
   `initialize()` → killed; lesson: give every coupled launch a wall-clock limit.
2. 6-digit dump/stats formatting; fixed with `dump_modify`/`stats_modify format float %.17g`.
