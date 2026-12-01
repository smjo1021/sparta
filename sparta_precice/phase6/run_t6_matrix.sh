#!/bin/bash
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
FAIL=0
for cfg in "circle 4" "sphere 1" "sphere 4"; do
  set -- $cfg
  echo "=================== $1 np=$2"
  $P/phase6/run_t6.sh $1 $2 2>&1 | grep -E "exit|Loop time|coupling finished|ERROR|Error|PARTNER"
  $PY -I $P/phase5/check_t5.py $P/phase6/cases/$1/run_native_np$2 $P/phase6/cases/$1/run_coupled_np$2 --attr-cols 2 --log-native log.native || FAIL=1
  grep -c "adapt" $P/phase6/cases/$1/in.coupled | sed 's/^/fix adapt lines in input: /'
done
echo "T6 MATRIX FAIL=$FAIL"
