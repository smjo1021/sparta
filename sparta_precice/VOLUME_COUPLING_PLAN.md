# Plan — preCICE volume (per-grid-cell) coupling for SPARTA

Date: 2026-12-01. Status: PLAN ONLY. Nothing implemented, built or run. Companion of
`SPARTA_PRECICE_ADAPTER_PLAN.md` (surface coupling, phases 0–12 done); same rules: every phase ends in a gate with
a numeric pass criterion, nothing passes by assumption, every claim below has a source or is marked UNVERIFIED.

Target tree: `git/dsmc/sparta`, branch `precice-adapter` (upstream dc8edf99 + the surface package). preCICE 3.5.0.

---

## 0. What volume coupling is, and when it is needed

Surface coupling (done) exchanges per-surface-element data at a wall. Volume coupling exchanges per-grid-cell
fields over a region of the flow: SPARTA sends the gas state (density, velocity, temperature, species) in an
overlap region and receives a state to impose there. Typical uses: DSMC–CFD hybrids with an overlap or buffer
region (Schwarz-type), a radiation or plasma solver that needs the gas state in the volume, or a second DSMC
domain. The material-response coupling does NOT need it; this plan is for a future partner of that kind.

What SPARTA can do with a received per-cell state matters as much as what it can send; §2 lists both sides.

---

## 1. Verified facts (this tree, 2026-12-01)

| Claim | Evidence |
|---|---|
| Child cells are stored per rank: `grid->cells[icell]` for `icell < nlocal` are owned, `nlocal..nlocal+nghost` are ghosts; each has `id` (cellint), `proc`, `lo[3]`, `hi[3]`, `nsplit`, `isplit` | `src/grid.h:136-172, 219-222` |
| Cut cells can be split: a split cell has sub-cells, each with its own flow volume; `cinfo[icell].volume` is the flow volume of a cell or sub-cell, `cinfo[icell].weight` the fnum weight, `cinfo[icell].type` = OUTSIDE/INSIDE/OVERLAP/UNKNOWN | `src/grid.h:184-193` |
| Per-grid custom attributes exist (`grid->add_custom/find_custom/remove_custom`, `edvec/edarray/eivec/eiarray`, `estatus`) and MIGRATE with cells: `pack_custom()` is called from the grid communication | `src/grid.h:70-92, 320-330`; `src/grid_comm.cpp:54-57, 216` |
| BUT ghost-cell values of custom attributes are refreshed only by `acquire_ghosts()`; `estatus` is written and never read; there is no Grid analogue of `Surf::spread_custom()` | `src/grid.h:76-85` (NOTE in the header) |
| A fix that stores per-cell data must set `gridmigrate = 1` and implement `pack_grid_one / unpack_grid_one / copy_grid_one / add_grid_one / reset_grid_count` (fix ave/grid does) | `src/fix.h:29, 91-96`; `src/fix_ave_grid.cpp:57, 804, 852, 933` |
| Per-grid outputs available: `compute grid` (n, nrho, nfrac, mass, massrho, massfrac, u, v, w, usq, vsq, wsq, ke, temp, erot, trot, evib, tvib, pxrho, pyrho, pzrho, kerho), `compute thermal/grid` (temp, press); time-averaged by `fix ave/grid` (`array_grid[nlocal][ncols]`, rows = local cell index) | `src/compute_grid.cpp`, `src/compute_thermal_grid.cpp`, `src/fix_ave_grid.cpp:153-182` |
| Per-grid INPUT paths that exist: `create_particles … custom density g_name / temperature g_name / vstream g_name / fractions g_name` (particles created per cell from custom per-grid attributes); `fix field/grid` (per-cell external acceleration from variables); surf-, grid- and equal-style variables can read `g_name` | `doc/src/create_particles.rst:29-50, 386-390`; `src/fix_field_grid.cpp`; `src/variable.cpp` |
| No existing SPARTA command imposes a target gas STATE in interior cells during a run (no "reservoir" fix: the files that read per-grid custom data are ambipolar, ablate, ave/grid, balance, emit/surf, emit/face/file, grid/check, halt, vibmode, create_particles, variable) | `grep` over `src/fix_*.cpp`, 2026-12-01 |
| Surface adapter facts carried over: fix hook order, run stop via `timer->force_timeout()`, custom-attribute update pattern, package build wiring | `SPARTA_PRECICE_ADAPTER_PLAN.md` §1 |
| preCICE: a participant may provide a volume mesh (vertices anywhere); mappings NN, RBF; `linear-cell-interpolation` needs cell connectivity (tetra/triangles); just-in-time mapping (3.2+, `experimental="true"`): `writeAndMapData` (write-conservative) and `mapAndReadData` (read-consistent) at arbitrary coordinates on a RECEIVED mesh (`api-access="true"`), NN / rbf-pum-direct / rbf only, "designed mainly for mesh-particle coupling"; remeshing (`allow-remeshing`) is experimental | `SPARTA_PRECICE_ADAPTER_PLAN.md` §9.3 (docs check 2026-11-25); re-verify against 3.5 docs in Phase V0 |

Consequences that shape the design:

1. **Cells are not static.** Load balancing moves cells between ranks every `fix balance` call; `fix adapt` creates
   and destroys cells. A preCICE mesh provided by SPARTA is fixed at `initialize()` (short of experimental remeshing),
   so either coupling is restricted to runs without balancing/adaptation during the coupled phase, or SPARTA uses
   just-in-time mapping and never provides a mesh at all (coordinates are passed with every write/read).
2. **Rows of `fix ave/grid` are local cell indices**, which change on migration; the adapter must address cells by
   `cells[icell].id`, never by row.
3. **Receiving a state is only half done in SPARTA.** Received values can land in per-grid custom attributes, but
   the only built-in consumers are `create_particles custom …` (at creation time, not every step) and `fix field/grid`
   (an acceleration, not a state). Imposing a CFD state in a buffer region during a run needs a new fix
   (§3.3, "fix reservoir/grid"), which is new DSMC physics, not plumbing, and the largest item of this plan.

---

## 2. Data contract (draft)

SPARTA → partner (per cell, window averages, SI; all from `compute grid` / `compute thermal/grid` via `fix ave/grid`):

| preCICE data | source column | note |
|---|---|---|
| `NumberDensity` | `nrho` | intensive |
| `MassDensity` | `massrho` | intensive |
| `Velocity` (vector) | `u v [w]` | intensive |
| `Temperature` | `thermal/grid temp` | intensive (translational) |
| `Pressure` | `thermal/grid press` | intensive |
| `SpeciesFraction` (per species) | `nfrac` with a species mixture | one scalar per group |
| optional extensive sums for conservative transfer | `n` (count), `mass`, `ke` × cell volume | needed if the write side must be conservative (JIT) |

partner → SPARTA (per cell, into custom per-grid attributes): `TargetNumberDensity`, `TargetVelocity`,
`TargetTemperature`, `TargetFractions`, plus a `BufferWeight` (0–1) marking where the target state is imposed.

Units SI, no conversion. Cell "position" = centre `(lo+hi)/2` of the cell or sub-cell; cell volume from `cinfo`.

---

## 3. Architecture options

### 3.1 Option A — SPARTA provides a volume mesh (static grid during coupling)

`fix precice/grid` registers one vertex per owned cell/sub-cell centre in a grid group, writes intensive fields,
reads received fields into custom per-grid attributes. Same code pattern as the surface fix (addressing by cell id,
ownership check per exchange). Requires: no `fix balance` and no `fix adapt` while the coupling is active, enforced
by an abort if `nlocal` or any owned cell id changes (the surface ownership check generalised). Mappings are done
on the partner side (serial partner) or read-consistent on both sides (parallel partner), as in the surface case.
Pros: fully verified pattern, exact NN transfer on matching cell centres. Cons: static grid only.

### 3.2 Option B — just-in-time mapping on the partner's mesh (dynamic grid)

SPARTA provides NO mesh. It receives the partner's volume mesh (`api-access="true"`, access region = the coupling
region's bounding box) and, at every window, calls `writeAndMapData(mesh, data, cell_centres_now, values)`
(write-conservative) and `mapAndReadData(mesh, data, cell_centres_now)` (read-consistent). Cells may migrate and
adapt freely: coordinates are passed each time. Pros: the only clean answer to a changing grid. Cons: experimental
API; intensive fields must be sent as extensive sums (value × cell volume) and turned back into densities with the
partner's cell volumes, because the JIT write is conservative only; NN/RBF-PUM only. UNVERIFIED until Phase V0:
behaviour with repeated calls at changing coordinates, parallel ranks, and zero-cell ranks.

### 3.3 The receiving side inside SPARTA — `fix reservoir/grid` (new physics, both options)

Imposes a target state in cells where `BufferWeight > 0`: at the end of every step (or every N steps) resample the
particles of those cells from a Maxwellian at the target density, velocity, temperature and fractions (delete and
re-create, or relax toward the target with weight w). This is the DSMC–CFD "buffer cell" method; its correctness is
a physics question (conservation, noise, over-constraint) with its own literature and must be verified on known
answers (uniform equilibrium, Couette, a 1-D shock buffer). It is independent of preCICE: Phase V4 tests it with
targets from a file before any coupling.

Recommendation: implement A first (plumbing is a near-copy of the verified surface fix), then B as the dynamic-grid
mode, and treat `fix reservoir/grid` as a separate deliverable that both modes feed.

---

## 4. Phases and gates

Conventions as before: `work/PHASEV<N>_LOG.md` per phase, tolerance 0 unless stated, native references regenerated
with the tested binary, no two coupled jobs concurrently.

### Phase V0 — preCICE volume facts (1 day)
- Read the 3.5 docs/sources for: volume meshes, JIT mapping (which mappings, constraints, parallel behaviour, whether
  repeated `writeAndMapData` with different coordinate sets per call is allowed), `allow-remeshing` status.
- Python solver dummies: (a) two participants with 3-D volume meshes and NN mapping; (b) one participant using JIT
  against a received volume mesh with coordinates that change every window.
- Gate V0: (a) runs; (b) runs with changing coordinates on 1 and 2 ranks, values arrive at the expected vertices
  (checked by an independent NN/sum computation). If (b) fails or is disallowed, Option B is dropped and §3.1's
  static-grid restriction becomes the design.

### Phase V1 — per-grid bridge, read-only (2 days)
- `fix precice/grid` skeleton in `src/PRECICE/`: grid group, per-cell vertex list (owned cells and sub-cells of
  type OUTSIDE/OVERLAP with `volume > 0`), `meshfile` dump (`vertexID cellID x y z volume`), ownership check on
  `cells[icell].id` per exchange, abort on `nlocal`/id change (Option A).
- Independent tool `tools/grid_cells.py`: cell centres and volumes from a `write_grid` file or from `dump grid`
  (`id xc yc zc vol`) for the same input.
- Gate V1: on a uniform 2-D grid (`examples/circle` cut by the circle) and a 3-D grid, 1 and 4 ranks: registered
  centres and volumes equal the independent list to 1e-14; cell-id union over ranks = all flow cells; sub-cells of
  split cells appear once each; a `fix balance` call between runs is detected and aborts (negative test).

### Phase V2 — write path (3 days)
- `write <data> <source>` with sources `c_ID[N]`, `f_ID[N]`, `g_name` (per-grid) as in the surface fix.
- Partner `partner_record_grid.py`: direct access or provided conformal mesh (same cell centres), records values.
- Gate V2: every received value bit-identical to SPARTA's `dump grid` of the same column at the same step (1/4
  ranks); Σ(nrho·volume) over cells on the partner = SPARTA's `compute reduce sum` of `c_grid[n]`-based counts to
  1e-12; coupled vs uncoupled twin bit-identical (writing does not perturb).

### Phase V3 — read path into custom per-grid attributes (2 days)
- `read <data> g_name`: owned values written, attribute created if absent; ghost values NOT assumed current
  (the grid.h NOTE); consumers that need ghosts must trigger `acquire_ghosts` — document and test which consumers do.
- Known-answer twin: native path = `custom grid … file` / `fix custom N grid file` (same mechanism as the surface
  test T5) vs preCICE delivery; consumer for the test = `create_particles … custom density/temperature/vstream`
  at a `run 0` boundary, and a grid-style variable dumped every window.
- Gate V3: dumped attributes and created particle counts per cell bit-identical between the two paths, 1/4 ranks.

### Phase V4 — `fix reservoir/grid` without preCICE (1–2 weeks; physics)
- Implement the buffer-cell state imposition (delete-and-recreate from a Maxwellian, per-cell targets from custom
  attributes, weight w).
- Gates (statistical, stated as such): (a) uniform gas at (n, u, T) imposed everywhere: sampled `compute grid`
  values match the targets within DSMC noise estimated from 5 seeds, no drift over 10 000 steps; (b) buffer at one
  end of a 1-D channel with a known Couette/Poiseuille-like analytic or a fine-DSMC reference: profile within noise;
  (c) conservation bookkeeping: particles created/deleted per step reported, momentum/energy of the buffer region
  tracked; (d) `fix balance` and `fix adapt` active (the fix migrates its per-cell state).

### Phase V5 — closed loop with a stand-in partner (1 week)
- Partner `partner_cfd1d.py`: a 1-D Euler/Navier–Stokes slab (or simply a prescribed, time-varying state) feeding
  the buffer; SPARTA sends its own state back; Option A static grid.
- Gate V5: with the partner prescribing the state SPARTA already has (uniform equilibrium), coupling changes nothing
  within noise (5 seeds); with a prescribed ramp in inflow density, the SPARTA buffer tracks it window by window
  (known answer: the imposed value, exact per window in the custom attribute; the sampled density within noise).

### Phase V6 — dynamic grid, Option B (1 week, only if V0(b) passed)
- JIT mode: `fix precice/grid … mode jit`; extensive sums for writes (value × `cinfo.volume`), partner divides by its
  volumes; reads consistent at current centres.
- Gate V6: V2/V3/V5 repeated with `fix balance 100` and `fix adapt` active; transfer exact per cell where NN is
  unambiguous (independent NN from both centre lists); totals conserved to 1e-12; no abort, no stale ghost use.

### Phase V7 — SPARTA–SPARTA volume echo and docs (3 days)
- Two SPARTAs exchanging tags/centres/state over an overlap region (the Phase-11 echo pattern in 3-D), docs page
  `doc/src/fix_precice_grid.rst` (+ `fix_reservoir_grid.rst`), examples and ctest entries, final regression.

Total: 5–7 weeks, of which `fix reservoir/grid` (V4) is about half and is the part that needs the most judgement.

---

## 5. Decisions needed before starting

- VD1 Target use case: DSMC–CFD overlap (needs V4) or one-way export of the DSMC state to another solver (V1–V3, V7
  only, about 2 weeks)? Everything below V4 is independent of the answer.
- VD2 Static grid acceptable in the coupled phase (Option A only) or must balancing/adaptation run (Option B, V0(b))?
- VD3 Which fields and which species groups; whether extensive (conservative) or intensive (consistent) transfer is
  wanted on each.
- VD4 Buffer method for V4: delete-and-recreate vs relaxation; cell-weight handling for split/cut cells.

## 6. Risks

- JIT mapping is experimental in preCICE 3.5; its parallel and repeated-coordinates behaviour is unverified (V0).
- Ghost custom values are stale by design (grid.h NOTE); any consumer touching ghost cells needs an explicit refresh.
- Split/cut cells near surfaces: sub-cells have their own volumes; the partner's cells may straddle the surface.
- `fix reservoir/grid` is physics; its gates are statistical and need agreed tolerances (plan them with 5 seeds).
