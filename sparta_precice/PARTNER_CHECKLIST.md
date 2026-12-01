# What a partner code must provide to couple with SPARTA through `fix precice`

Scope: the SPARTA side (`fix precice`, package `src/PRECICE`) is partner-agnostic. The authoritative contract is `INTERFACE_SPEC.md`; this file is the practical checklist. Everything below is what the
OTHER code (your material-response solver, or any future code) must do, plus the XML that binds the two.
Verified against the Phase 3–9 gates (2026-11-27/28); see `work/PHASE*_LOG.md`.

## 1. preCICE participant

- Link preCICE ≥ 3 (C++: `precice::Participant`; Python: `pyprecice`; Fortran/C bindings exist). Any language.
- Construct `Participant(name, config.xml, rank, size)` with the name used in the XML.
- Provide a mesh of vertices where the boundary data live (recommended: the SAME element centroids SPARTA uses, from
  `tools/surf_centroids.py file.surf`, so nearest-neighbor mapping is exact), or receive `SPARTA-Mesh` with
  `api-access="true"` and read/write directly on it (Phase 3/4 partners do that).
- Call `initialize()`, then loop `while isCouplingOngoing(): read → solve → write → advance(getMaxTimeStepSize())`,
  then `finalize()`. For implicit schemes also honour `requiresWritingCheckpoint()` / `requiresReadingCheckpoint()`.

## 2. Data contract (names are free; these are the Phase-1 defaults)

| data | direction | SPARTA source/sink | units (SI) | sign / meaning |
|---|---|---|---|---|
| HeatFlux | SPARTA → partner | `compute surf … etot` (via `fix ave/surf`) | W/m² | net energy flux INTO the wall (incident − reflected − emitted) |
| Pressure | SPARTA → partner | `press` | Pa | normal pressure |
| Shear (vector, dim comps) | SPARTA → partner | `shx shy [shz]` | Pa | shear stress components |
| MassFlux | SPARTA → partner | `mflux` | kg/m²/s | net mass flux into the wall |
| Temperature | partner → SPARTA | custom `s_name` used by `surf_collide diffuse s_name` | K | wall temperature per element, must be > 0 |
| BlowingDensity / BlowingTemperature / BlowingVelocity (vector) | partner → SPARTA | custom attrs used by `fix emit/surf … custom density/temperature/vstream` | 1/m³, K, m/s | emission properties per element |

- Vector data have `dimensions` components (2 in a 2-D SPARTA run); a 2-D velocity fills columns 1–2 of SPARTA's
  3-column vstream attribute.
- Values are per unit area and time-averaged by SPARTA over one coupling window (`fix ave/surf … ave one`).
- No unit conversion happens anywhere; both codes use SI (SPARTA `units si`).

## 3. Timing (serial scheme, partner FIRST, SPARTA SECOND — the verified layout)

- The partner sets the window length (`time-window-size method="first-participant"`); SPARTA runs `Nevery` DSMC
  steps per window regardless of its own `dt`.
- Window k: partner reads SPARTA's window-(k-1) data (zeros before the first exchange), computes, WRITES its window-k
  boundary values, advances. SPARTA uses those values during window k (steps (k-1)·Nevery+1 … k·Nevery) and writes its
  window-k averages at the end. Verified bit-exactly in Phases 4–6.
- Before the first exchange the partner must write sensible initial values (e.g. the initial wall temperature);
  SPARTA reads them right after `initialize()`.
- SPARTA stops its run by itself when the partner's scheme reaches `max-time`/`max-time-windows`.

## 4. XML (`precice-config.xml`) — the only file that changes when the partner changes

- `<participant name="MR">`: provide your mesh (or receive SPARTA-Mesh with api-access), `write-data`/`read-data`,
  and the mappings (serial partner: `direction="read" … consistent` for fluxes, `direction="write" … consistent` for
  the values you send).
- `<m2n:sockets acceptor="MR" connector="SPARTA" exchange-directory="." />` (both processes started in the same
  directory). `<m2n:mpi>` does not connect under Homebrew Open MPI 5 (PHASE8_LOG).
- `<coupling-scheme:serial-explicit|serial-implicit>` with `<participants first="MR" second="SPARTA" />`.
  Serial-implicit note: acceleration can only act on second→first data (SPARTA's fluxes) in this layout (plan D5).
- Validate with `precice-config-validate precice-config.xml <participant>` for BOTH participants.

## 5. SPARTA input side (unchanged across partners)

```
compute q  surf all all etot press shx shy mflux
fix    qa  ave/surf all 1 250 250 c_q[*] ave one
fix    pc  precice all 250 precice-config.xml SPARTA SPARTA-Mesh &
           write HeatFlux f_qa[1] write Pressure f_qa[2] write Shear vector f_qa[3] f_qa[4] write MassFlux f_qa[5] &
           read Temperature s_Tw readmin s_Tw 1.0
surf_collide 1 diffuse s_Tw 1.0
run 100000000          # the coupling ends the run
```
Only the data NAMES on this line must match the XML. Swapping the partner (Phase 9) changed nothing here.

## 6. Launch

Start both in one directory (handshake files in `precice-run/`), partner in the background, SPARTA under `mpirun`;
give both a wall-clock guard. If SPARTA aborts on an input error the partner blocks in `initialize()` — kill it.
