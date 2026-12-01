# Phase 7 log — time windows, implicit coupling, re-sample checkpoint policy

Date: 2026-11-28. Decisions used: D2 = re-sample (no particle rollback), D5 = option (b): SPARTA first, MR second,
fixed `time-window-size` in the XML, acceleration on Temperature. Gate T7: see per-test verdicts; T7.3 steady-limit
section appended when the thin-slab runs finish. Plan §4 Phase 7. Artifacts `../phase7/`.

## Code (package `sparta/src/PRECICE/`, uncommitted)

- Checkpoint protocol: `requiresWritingCheckpoint()` before `advance` (records the step), `requiresReadingCheckpoint()`
  after: a repeated window is simply the next Nevery steps with the newly received values (re-sample). Every
  advance prints `Fix precice: step S window W iteration I complete|repeat (re-sample)`.
- Keywords: `init s_name value` (initial owned values of a read attribute, first run), `initread yes|no` (read after
  `initialize()`; needed because a FIRST participant only has initial data then), `dt window` (only mode; SPARTA
  subcycling rejected), `checkpoint resample` (only mode; rollback rejected with a clear message).
- Global vector `f_ID[1..4]` = ongoing, completed windows, iteration in the current window, total advances.
- Partners: `partner_radeq.py` now supports initial data, checkpoints, either participant order (`--read-time dt|0`);
  new `partner_mr1d.py` (1-D transient slab, explicit FD, radiative front face, true rollback on checkpoint) and
  `partner_const.py` (fixed T, records every re-sample).
- Configs `phase7/config/*.xml`: SPARTA first, Temperature exchange `initialize="true"` (MR writes T0 before
  `initialize()`), explicit; implicit none/Aitken/IQN-ILS at 1e-3 and at 0.15; slab variants; re-sample variant
  (`min-iterations = max-iterations = 10`, no convergence measure). All validate.

## T7.0 / T7.1 — explicit, SPARTA first: PASS (known answer)

Native `fix surf/temp` twin vs coupled (`init s_temperature 100 initread yes`, MR initializes Temperature = 100):
850 dump values and 9 stats rows identical; 8 windows, 8 advances, run stopped at step 2000; partner log shows
window k writing T = law(q_k) with q_k = SPARTA's window-k flux (read at relative time dt as second participant).
So the SPARTA-first protocol is: `initialize()` delivers the initial T; after `advance(k)` SPARTA holds T_{k+1}.

## T7.2 — implicit coupling: converges only above the DSMC noise floor; acceleration does not help

| tolerance (rel, Temperature) | none | Aitken | IQN-ILS | note |
|---|---|---|---|---|
| 1e-3, max 10 | 10 / window, never converged | 10, never | 10, never | residual plateau 7–15 % in every window (`precice-MR-convergence.log`), 80 advances, SPARTA stopped at step 20000 |
| 0.15, max 10 | 2 1 1 1 1 1 1 1 (9 total) | 3 1 1 1 1 1 1 1 (10) | 3 1 1 1 1 1 1 1 (10) | all windows converged; only the first window (T 100 → ~790 K) needs >1 iteration |

- The mechanics are correct: iterations = advances, `requiresReadingCheckpoint` drives the repeats, SPARTA re-samples
  and stops when the partner's scheme ends (verified for 80-advance runs).
- The plan's expectation "IQN ≤ Aitken ≤ none" is NOT observed: at the noise floor the accelerators act on noise
  (Aitken/IQN take 3 iterations in window 1 where plain iteration takes 2). Keep plain iteration or Aitken with a
  tolerance at or above the noise floor; use `max-iterations` as the cap.

## T7.4 — re-sampling statistics at fixed T (partner_const, 500 K, 4 windows × 10 iterations)

- Windward elements (27 of 50 with mean flux > 1000 W/m²): relative flux scatter between successive re-samples of one
  250-step block: median 0.171 (0.117–0.419). Lag-1 correlation 0.003: successive re-samples are independent.
- Mean of 10 re-samples reduces the scatter to 0.054 = 0.171/√10 exactly.
- Window means vary 1.8× more than pure noise would give (the flow and the adapted grid still evolve slowly).
- Predicted relative L2 residual floor of T = law(q) between re-samples: median 0.056 (0.043–0.117), consistent with
  the observed 7–15 % plateau (which includes the leeward elements with larger relative noise).
- Design consequence (for the interface spec): the implicit tolerance must exceed the noise floor
  ≈ 0.17/√(Nevery/250)/… or Nevery must be raised; the floor scales as 1/√(samples per window).

## T7.3 — implicit vs explicit, slab partner (L = 5 mm, 60 windows): transient agreement

- Explicit, 5 seeds; implicit (Aitken, tol 0.15): every window converged in 1 iteration (the slab changes less than
  the tolerance per window), i.e. same cost as explicit. (First attempt lost to a kill-by-name collision between two
  concurrently running jobs; rerun alone.)
- At window 60 the slab is still heating (~3 K/window), so this compares trajectories, not the steady state:
  windward/all: mean T 387.5 K (explicit) vs 387.7 K (implicit); per-element σ from 5 seeds median ~1.6 K;
  max |ΔT|/σ 3.64, 2 of 50 elements > 3σ (leeward low-σ elements inflate z; see the thin-slab section below).
- Steady-limit run with a 1 mm slab and 120 windows: appended below.

## Lessons

- NEVER run two coupled jobs concurrently when the launch scripts kill partners/SPARTA by process name.
- The "failed (exit 1)" status of some background jobs came from a trailing `pkill` with nothing to kill.

## T7.3 (continued) — steady limit with a 1 mm slab, 120 windows: PASS (implicit ≡ explicit within DSMC noise)

- Runs (sequential, alone): 5 explicit seeds (12346–12350) and 1 implicit (Aitken, tol 0.15; converged every window in
  1 iteration → 120 advances each, identical cost). The slab reaches steady state by window ~40; over the last 20
  windows the windward front temperatures drift by 0.24 K/window (implicit) and 0.25 K/window (explicit), fluctuating
  ±10 K window to window around ≈690 K on the stagnation element (DSMC noise, not transient).
- Final window, 28 windward elements (mean T > 350 K): explicit mean 571.28 K, implicit 572.58 K; per-element σ from the
  5 seeds median 4.3 K (1.4–9.3 K).
- Global bias: implicit − explicit = +1.31 K, standard error 0.94 K (ratio 1.4, not significant); the implicit mean is
  the highest of the 6 runs (explicit 570.5–572.1 K), probability 1/6 under the null. A residual bias of order 1 K
  (0.2 %) can therefore neither be claimed nor excluded with 5 seeds.
- Per-element z = |ΔT|/σ: implicit vs 5 seeds: max 6.31, 5 elements > 2σ, 1 > 3σ. The plan's criterion "max z < 3" is
  NOT met — but it is not met by the explicit seeds among themselves either: leave-one-out (each seed vs the other
  four, same statistic) gives max z = 5.7, 4.1, 11.0, 4.2, 9.8 and 1–4 elements > 3σ. With 4–5 seeds the per-element
  σ is too uncertain (≈35 %) for a z-test; the implicit run is statistically indistinguishable from the explicit
  population by every statistic computed (max z, counts, bias, rank).
- Verdict: the re-sample policy (D2) and the SPARTA-first implicit layout (D5-b) give the same steady state as explicit
  coupling within the DSMC noise of this case. The plan's literal z-criterion is replaced by the leave-one-out
  comparison (recorded in the plan).

## Gate T7 summary

| test | result |
|---|---|
| T7.0 timing (SPARTA first) | PASS, bit-identical to native |
| T7.1 explicit window count / stop | PASS (8 windows, step 2000) |
| T7.2 implicit converges | PASS only with tolerance above the noise floor (0.15 here); ordering IQN ≤ Aitken ≤ none NOT observed |
| T7.3 implicit vs explicit steady limit | PASS within noise (leave-one-out statistic); no significant bias |
| T7.4 re-sampling statistics | measured: 17 % flux scatter per 250-step block, independent re-samples, 1/√N averaging |

Design guidance for the interface spec (Phase 10): choose `Nevery` so that the per-element flux noise is acceptable
(scatter ∝ 1/√Nevery; 17 % at 250 steps for this case), set the implicit relative tolerance on Temperature ≈ 1.5× the
predicted T residual floor (≈ 0.25 × flux scatter × √2 in the radiative-equilibrium regime), cap with
`max-iterations`, prefer plain iteration or Aitken; implicit coupling pays only in windows where the MR state changes
by more than the noise (start-up, trajectory events).
