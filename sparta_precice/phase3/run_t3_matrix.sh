#!/bin/bash
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
FAIL=0
for c in circle sphere; do
  for in in explicit distributed; do
    for np in 1 4; do
      echo "=================== $c $in np=$np"
      $P/phase3/run_t3.sh $c in.$in $np $in || FAIL=1
      $PY -I $P/phase3/check_t3.py $P/phase3/cases/$c/run_${in}_np$np $P/phase3/cases/$c/$c.surf $np || FAIL=1
    done
  done
done
echo "=================== circle group2 (ids 1,2 only) np=4: ranks 2,3 must register 0 vertices"
$P/phase3/run_t3.sh circle in.group2 4 group2 || FAIL=1
$PY -I $P/phase3/check_t3.py $P/phase3/cases/circle/run_group2_np4 $P/phase3/cases/circle/circle.surf 4 --expect-ids 1,2 || FAIL=1
head -1 $P/phase3/cases/circle/run_group2_np4/mesh.*
echo "T3 MATRIX FAIL=$FAIL"
