# Interface specification: SPARTA (DSMC) ↔ material-response solver via preCICE

Version 1.0, 2026-11-28. Companion of `PARTNER_CHECKLIST.md` (practical checklist) and
`SPARTA_PRECICE_ADAPTER_PLAN.md` (design + verification record). Everything stated here was verified in
`work/PHASE*_LOG.md` unless marked "guidance".

## 1. Roles and scheme (decisions D2, D5)

- Participants: `SPARTA` (first) and the material-response solver, called `MR` below (second), serial coupling
  scheme (`serial-explicit` or `serial-implicit`), fixed `time-window-size` in the XML (physical time in seconds
  of the MR solver). SPARTA runs `Nevery` DSMC steps per window regardless of its own time step (quasi-steady).
- Implicit coupling: acceleration and convergence measure act on `Temperature` (second → first). SPARTA repeats a
  window by re-sampling (no particle rollback); MR must roll back its own state on
  `requiresReadingCheckpoint()`.
- Transport: `<m2n:sockets acceptor="MR" connector="SPARTA" exchange-directory="." />` (MPI ports do not connect
  with Open MPI 5 on macOS; may work on a cluster, not required).

## 2. Meshes

- `SPARTA-Mesh` (provided by SPARTA): one vertex per explicit surface element of the coupled surf group, at the
  element centroid (line midpoint in 2-D, triangle centroid in 3-D), `dimensions` = 2 or 3 = SPARTA's dimension.
  Vertices are static for the whole run (verified under load balancing, distributed surfs, grid adaptation).
- `MR-Mesh` (provided by MR): the recommended choice is the same centroids, computed from the SPARTA surf file
  (`tools/surf_centroids.py` or the embedded parser in `examples/precice/partner_radeq.py`), so that
  `nearest-neighbor` mappings are exact (bit-identical data transfer, verified). Any other mesh needs a mapping
  choice (consistent for the per-area quantities below) and its interpolation error is MR's responsibility.
- Mappings are configured on the MR side (serial participant): `direction="read"` SPARTA-Mesh → MR-Mesh
  `consistent` for fluxes; `direction="write"` MR-Mesh → SPARTA-Mesh `consistent` for the values MR sends.

## 3. Data (SI units, per surface element, time-averaged over one window by SPARTA)

| preCICE data | type | from → to | SPARTA source / sink | unit | definition / sign |
|---|---|---|---|---|---|
| `HeatFlux` | scalar | SPARTA → MR | `compute surf … etot` (default; D3 open) via `fix ave/surf` | W/m² | net energy flux INTO the wall: incident particle energy minus outgoing (reflected/emitted) energy, including internal modes and, with surface chemistry, the `echem` term; positive = heating the wall |
| `Pressure` | scalar | SPARTA → MR | `press` | Pa | normal momentum flux (magnitude) |
| `Shear` | vector (dim) | SPARTA → MR | `shx shy [shz]` | Pa | shear stress components |
| `MassFlux` | scalar | SPARTA → MR | `mflux` | kg/m²/s | net mass flux into the wall (incident − reflected − emitted) |
| `Temperature` | scalar | MR → SPARTA | custom per-surf vector used by `surf_collide diffuse s_name` | K | wall temperature; must be > 0 (`readmin`) |
| `BlowingDensity`, `BlowingTemperature` | scalar | MR → SPARTA | custom vectors for `fix emit/surf … custom density / temperature` | 1/m³, K | number density and temperature of the emitted gas |
| `BlowingVelocity` | vector (dim) | MR → SPARTA | custom 3-column array for `fix emit/surf … custom vstream` | m/s | stream velocity of the emitted gas |

- Names are configuration (any name works if XML and the `fix precice` line agree).
- Per-species mass fluxes: use a `compute surf` with a species mixture (one column per group) and one `write` per
  column.
- Nothing converts units; both codes use SI.

## 4. Time and data-exchange protocol (verified bit-exactly, Phases 4–7)

- Window k covers SPARTA steps (k−1)·Nevery+1 … k·Nevery. SPARTA uses the Temperature (and blowing values) it
  holds at the START of the window for all its steps and writes the window AVERAGES of the fluxes at the end.
- Serial, SPARTA first: `initialize()` gives SPARTA the initial Temperature that MR wrote as initial data
  (`exchange … initialize="true"`, MR calls `writeData` before `initialize()` when `requiresInitialData()`).
  SPARTA then computes window 1 and sends q₁; MR reads q₁ (relative time = dt), integrates its window 1, writes
  T₂; SPARTA's `advance(1)` returns with T₂, used in window 2. In general T_{k+1} = MR(q_k).
- Implicit: within window k, iteration i: SPARTA samples with T_k^{(i)}, sends q_k^{(i)}; MR restores its
  checkpoint, integrates, writes T_k^{(i+1)}; preCICE applies acceleration and the convergence measure to
  Temperature; on convergence (or `max-iterations`) the window completes. SPARTA's step counter keeps increasing
  (each iteration is Nevery more steps); the fix's global vector reports window / iteration / total blocks.
- Run end: SPARTA stops its `run` when the scheme's `max-time` / `max-time-windows` is reached; MR's loop ends
  the same way.

## 5. Noise and tolerances (measured on the 2-D circle example, 25k particles, 50 elements, Nevery = 250)

- Per-element relative scatter of the window-averaged heat flux between independent re-samples at identical wall
  temperature: median 0.17 (0.12–0.42) on windward elements; successive re-samples are statistically independent;
  the mean of N re-samples scales as 1/√N.
- The relative L2 residual of the Temperature between implicit iterations therefore cannot fall below ≈ 0.05–0.1
  in the radiative-equilibrium regime (T ∝ q^¼). Guidance: `relative-convergence-measure` on Temperature ≈ 1.5×
  that floor (0.15 was used), `max-iterations` 5–10, plain iteration or Aitken (IQN-ILS brought no benefit at the
  floor), and raise `Nevery` (noise ∝ 1/√Nevery) if a tighter tolerance is needed.
- Implicit vs explicit coupling gave the same steady wall temperature within the DSMC noise (no bias detectable
  with 5 seeds; a bias below ≈ 1 K / 0.2 % is not excluded).

## 6. What MR must implement (API calls, any language binding)

```
Participant p(name, xml, rank, size)
ids = p.setMeshVertices("MR-Mesh", centroids)
if p.requiresInitialData(): p.writeData("MR-Mesh","Temperature", ids, T0)
p.initialize()
while p.isCouplingOngoing():
    if p.requiresWritingCheckpoint(): save state
    dt = p.getMaxTimeStepSize()
    q  = p.readData("MR-Mesh","HeatFlux", ids, dt)       # end of the current window
    advance the material solution by dt with q as the front-face net heat flux
    p.writeData("MR-Mesh","Temperature", ids, Tfront)
    p.advance(dt)
    if p.requiresReadingCheckpoint(): restore state
p.finalize()
```
Reference implementations: `partners/partner_radeq.py` (algebraic law), `partners/partner_mr1d.py` (1-D transient
slab with true rollback), `partners/cpp/partner_radeq.cpp` (C++).

## 7. SPARTA side (fixed; see doc/fix_precice.txt)

```
fix pc precice <group> <Nevery> precice-config.xml SPARTA SPARTA-Mesh
    write HeatFlux f_q[1] write Pressure f_q[2] write Shear vector f_q[3] f_q[4] write MassFlux f_q[5]
    read Temperature s_Tw readmin s_Tw 1.0 init s_Tw <T0> initread yes
```
`fix ave/surf` with `Nfreq = Nevery` must precede it; `surf_collide diffuse s_Tw …` follows it.

## 8. Out of scope (as of 1.0)

Surface recession / moving mesh (D4), particle rollback for implicit coupling, SPARTA sub-cycling within a
window, unit conversion, per-grid (volume) coupling, MPI-ports transport on macOS.
