# Phase 9 log — partner-swap drill (universality)

Date: 2026-11-28. Gate T9: PASSED (T9.1, T9.2). Plan §4 Phase 9. Artifacts `../phase9/`, `../partners/cpp/`,
`../PARTNER_CHECKLIST.md`.

## Deliverables

- `partners/cpp/partner_radeq.cpp` (+ CMakeLists): C++ twin of the Python partner, same `fix surf/temp` law, built
  against `precice::precice` (C++17), 42 KB executable. Takes the data names as arguments.
- `PARTNER_CHECKLIST.md`: what any future partner must provide (participant, mesh, data contract with units and
  signs, timing protocol, XML, launch), written from the verified gates.

## T9.1 — swap Python → C++ partner, nothing else changes: PASS

- Phase-6 case directories copied verbatim: SPARTA input and `precice-config.xml` byte-identical (`diff` empty);
  only the launch command changed (`partner_radeq.py` → `partner_radeq`).
- circle 1 rank, circle 4 ranks, sphere 4 ranks: coupled runs bit-identical to the native `fix surf/temp` runs
  (850 / 850 / 5100 dump values, 9 stats rows each).
- The C++ and Python partner logs (window, id, q, T; 400 rows, 17 digits) are identical: libm `pow` from C++ and from
  CPython agree to the last bit, and both partners received identical fluxes.

## T9.2 — rename the data end to end: PASS

`HeatFlux → q_wall`, `Temperature → T_wall` in the XML (sed) and in ONE line of the SPARTA input (the `fix precice`
line: `write q_wall f_1 read T_wall s_temperature`); partner told the new names on its command line. Renamed XML
validates; circle 1 rank bit-identical to native. No other SPARTA line, and no adapter code, is touched by a rename.

## What this establishes (plan §3.2 claims)

- The adapter is a name-to-name mapper; the partner's language, implementation and even the data names are
  configuration, not code.
- Changing to a third code tomorrow = that code's adapter + XML (+ data names on the fix line if they differ).
