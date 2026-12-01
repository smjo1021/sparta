#!/bin/bash
# Pre-test of Phase 11: the fix surf/temp law written as a surf-style variable + fix custom must reproduce
# fix surf/temp bit for bit in a single uncoupled run. Binary = the private clone's build.
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/build_mpi_precice/src/spa_mac_mpi
C=$P/phase11/pretest; PY=$P/venv/bin/python; FAIL=0
for np in 1 4; do
  $P/tools/run_case.sh $C in.native $np native $SPA | tail -1
  $P/tools/run_case.sh $C in.lawonly $np lawonly $SPA | tail -1
  echo "--- np=$np: law-only vs native (all columns, all blocks; stats rows)"
  $PY -I $P/phase5/check_t5.py $C/run_native_np$np $C/run_lawonly_np$np --attr-cols 0 --log-native log.native --log-coupled log.lawonly | grep -E "dump columns|stats rows|RESULT|FAIL" || FAIL=1
done
echo "PRETEST FAIL=$FAIL"
