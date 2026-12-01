#!/bin/bash
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
FAIL=0
for cfg in "circle 1" "circle 2" "circle 4"; do set -- $cfg
  echo "=================== T8.1 $1 np=$2 (fix balance active, explicit surfs)"
  $P/phase8/run_t8.sh $1 $2 2>&1 | grep -E "exit|Loop time|coupling finished|ERROR|PARTNER"
  $PY -I $P/phase5/check_t5.py $P/phase8/cases/$1/run_native_np$2 $P/phase8/cases/$1/run_coupled_np$2 --attr-cols 2 --log-native log.native || FAIL=1
done
echo "=================== T8.2 sphere np=4 (distributed surfs + fix balance, ownership check live)"
$P/phase8/run_t8.sh sphere 4 2>&1 | grep -E "exit|Loop time|coupling finished|ERROR|PARTNER"
$PY -I $P/phase5/check_t5.py $P/phase8/cases/sphere/run_native_np4 $P/phase8/cases/sphere/run_coupled_np4 --attr-cols 2 --log-native log.native || FAIL=1
echo "=================== T8.3 circle np=4 over m2n:mpi (vs the sockets run above)"
$P/phase8/run_t8.sh circle 4 $P/phase8/config/precice-config-radeq2d-mpi.xml "" mpi 2>&1 | grep -E "exit|Loop time|coupling finished|ERROR|PARTNER"
$PY -I $P/tools/compare_dumps.py $P/phase8/cases/circle/run_coupled_np4/dump.surf.txt $P/phase8/cases/circle/run_mpi_np4/dump.surf.txt || FAIL=1
echo "T8 MATRIX FAIL=$FAIL"
