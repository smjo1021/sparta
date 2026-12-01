# Phase 12 log — two more shipped examples: SPARTA-to-SPARTA mirror and 3-D sphere

Date: 2026-12-01. Tree: `git/dsmc/sparta` (branch precice-adapter), binary `build_mpi_precice`. All work logged here
(home of the record since 2026-12-01). Nothing committed; `git status` shows the new example files untracked.

## Added under `examples/precice/`

| file | content |
|---|---|
| `in.circle.mirror` | the Phase-11 Test A input, shipped form: participant A (default) starts participant B with `if "${spawn} == yes" then "shell sh partner.sh ${mpirun} -np ${np} ${sparta} -in in.circle.mirror -var who B -var other A -var spawn no …"`; wall law inline with the abs() guard; `fix tl custom`; dump of f_1, tsurf and the received flux |
| `precice-config-mirror.xml` | parallel-explicit, 8 windows, read-consistent NN mappings on both sides (Phase 11 config) |
| `in.sphere.radeq` | the Phase-6 sphere closed loop in the shipped SPARTA-first form (`init s_temperature 100 initread yes`, partner initializes Temperature), partner started via `shell`/`partner.sh` with `sphere.surf` |
| `precice-config-3d.xml` | the shipped 2-D explicit config with `dimensions="3"` |
| `sphere.surf` | 300-triangle sphere from examples/adjust_temp |
| `log.01Dec26.mpi_{1,4}.circle.mirror`, `log.01Dec26.mpi_{1,4}.sphere.radeq` | reference logs, made the way the harness runs them |
| `README`, `run.sh` | documented; `run.sh [N] [circle|sphere|implicit|mirror]` with one branch per case |

## Verification before shipping

- Native sphere references regenerated with THIS binary (`phase12/sphere_native/run_native_np{1,4}`).
- `in.sphere.radeq` run as a user would, 1 and 4 ranks: 8 windows, stop at 2000, all 9 numeric stats rows identical
  to the native `fix surf/temp` sphere run (`phase12/sphere_example/`).
- `in.circle.mirror`:
  - equal ranks (A 4, B 4, `-var np 4`): A and B both identical to the native circle run at 4 ranks (the twin property);
  - harness style (B on 1 rank, the `np` default): A 1 / B 1 identical to native np1; A 4 / B 1 runs to completion
    but is NOT the twin case (different rank counts give different fluxes), so its reference log is a deterministic
    regression log, not a known answer — stated in the README. (`phase12/mirror_example/`.)
- ctest after reconfiguring with `SPARTA_SPA_ARGS="-var python <venv> -var sparta <binary> -var mpirun <mpirun>"`:
  6/6 pass (`mac_mpi.in.{circle.mirror,circle.radeq,sphere.radeq}.mpi_{1,4}`, 1.4–9.2 s each), `phase12/ctest_examples.log`.

## Notes

- An input started by the harness cannot know its own binary or rank count, hence `-var sparta`, `-var mpirun`,
  `-var np` for the mirror case; unused `-var` definitions are harmless for the other inputs.
- Two nested `mpirun` jobs (A spawning B through `partner.sh`) work because `partner.sh` strips the OMPI_/PMIX_/PRTE_
  environment of the spawning rank.
- My first `run.sh` edit put the mirror branch after the circle launch line (would have run both); rewritten as a
  `case` statement before shipping.
