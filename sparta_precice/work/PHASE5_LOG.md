# Phase 5 log — read path (partner → SPARTA)

Date: 2026-11-27. Gate T5: PASSED (T5.1, T5.2, T5.3). Plan §4 Phase 5. Artifacts `../phase5/`.

## Code (package `sparta/src/PRECICE/`, uncommitted)

- `read <data> s_name`: the custom per-surf attribute is looked up or CREATED in the fix constructor (scalar datum →
  custom vector; vector datum → custom array with one column per component; an existing attribute may have more
  columns, e.g. a 3-column `vstream` array fed by a 2-D vector fills columns 1–2). So `fix precice` can precede the
  `surf_collide`/`fix emit/surf` that refer to the attribute, exactly like `fix surf/temp`.
- `readmin s_name value`: abort (`error->all`, after an MPI max-reduce) if any received value is below `value`.
- `read_fields(rtime)`: `readData` at relative time `rtime` → owned custom values for the registered vertices →
  `surf->estatus[idx] = 0` → `modify->custom_surf_changed()` (the same two calls the native `custom`/`fix custom`
  file path makes, `custom.cpp:394,609`, `fix_custom.cpp:75`). Called once after `initialize()` and once after every
  `advance()` while the coupling is ongoing, with `rtime = getMaxTimeStepSize()` (end of the new window).
- Attributes created by the fix are removed in the destructor.

## T5.1 — temperature, known answer vs the native file path: PASS

- Case `phase5/cases/temp`: circle (examples/custom data.circle, 50 lines, N+O air at 100 m/s), `global nrho 1.0 fnum 0.001`
  (≈44 000 particles; the shipped `fnum 1.0` gives 43 particles and was replaced for a meaningful test), 2000 steps,
  `surf_collide 1 diffuse s_tsurf 0.0`, per-step files `file.custom.<step>` (step 0..2000 by 250) with
  T(id,step) = 300 + 7·id + 0.123456789·(step/250) + id·step·1e-7 (17-digit values).
  Native twin: `custom surf create tsurf float 0 file file.custom.0 1 tsurf` + `fix cust custom 250 surf file file.custom.* 1 tsurf`.
  Coupled twin: identical except the `fix custom` line → `fix pc precice all 250 precice-config.xml SPARTA SPARTA-Mesh
  read Temperature s_tsurf readmin s_tsurf 1.0` and `run 100000` (8 windows stop it at 2000). Both dump
  `id s_tsurf f_qa[*]` (etot, press averaged over 250 steps) every 250 steps with 17 digits.
- Partner `partners/partner_prescribe.py` (conformal MR-Mesh, NN consistent WRITE mapping on the serial partner):
  in window k writes the values of `file.custom.<(k-1)·250>`.
- Result (`phase5/check_t5.py`): 1 and 4 ranks: all 1300 dump values identical (s_tsurf at steps 250..1750 and both
  flux columns at all 8 steps) and all 21 numeric stats rows identical (Np, Natt, Ncoll, Nscoll, Nscheck). The
  s_tsurf column of the LAST block differs by construction (native applies `file.custom.2000` at the end of step
  2000; the coupling has ended, so the adapter does no further read) — reported, not compared; no step follows.
- Timing fact established (the serial-explicit, MR-first protocol): SPARTA's `initialize()` returns with MR's
  window-1 data available, and after `advance(k)` MR's window-(k+1) data is available; reading at relative time
  `dt` gives those values. Any one-window offset would have broken bit-identity of the particle statistics.

## T5.2 — emission properties (density, temperature, 2-D velocity) vs the native file path: PASS

- Case `phase5/cases/emit`: examples/emit `in.emit.surf.flow` basis (50-line circle emitting N+O, ≈28 500 particles,
  **`fix 1 balance 10 1.0 rcb part` active**), 300 steps, `fix in emit/surf air all custom density s_nrho custom
  temperature s_tb custom vstream s_vb twopass`, per-step files `file.emit.<step>` (0,100,200,300; 5 columns
  nrho, T, vx, vy, vz=0). Native: `custom surf create nrho float 0 create tb float 0 create vb float 3 file file.emit.0 5 …`
  + `fix cust custom 100 surf file file.emit.* 5 nrho tb vb[1] vb[2] vb[3]`. Coupled: `fix pc precice all 100 … read
  BlowingDensity s_nrho read BlowingTemperature s_tb read BlowingVelocity s_vb` (2-D vector into the 3-column array;
  column 3 keeps the file's 0).
- Result: 1 and 4 ranks: all 1350 dump values identical (5 attribute columns at steps 100, 200; etot/press/mflux at
  all 3 steps), 4 numeric stats rows identical. Emission tasks are rebuilt on `custom_surf_changed()` in both paths.
- Found on the way: the `fix emit/surf` doc example uses `custom nrho s_name`, but the code
  (`fix_emit_surf.cpp:1836-1890`) accepts `density`, `temperature`, `vstream`, `speed`, `fractions`. Doc discrepancy.

## T5.3 — out-of-range received value: PASS

`readmin s_tsurf 1000.0` on the temp case (values 307–650) → `ERROR: Fix precice received a value of Temperature
below 1000` at the first read (after `initialize()`), exit 1 on 4 ranks, no particle step run, partner exited, no
stray processes.

## Lessons

- Every coupled launch now runs under `perl -e 'alarm …'` wall-clock guards (phase5/run_t5.sh); a SPARTA input error
  otherwise leaves the partner blocked in `initialize()` forever.
- Phase 7 inherits the timing facts above; T7.0 should re-verify them for the implicit scheme.
