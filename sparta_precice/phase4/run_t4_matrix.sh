#!/bin/bash
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
FAIL=0
run_check () {  # case input np mode tag dim
  echo "=================== $1 $2 np=$3 mode=$4"
  $P/phase4/run_t4.sh $1 $2 $3 $4 $5 || FAIL=1
  $PY -I $P/phase4/check_t4.py $P/phase4/cases/$1/run_${5}_np$3 $P/phase4/cases/$1/$1.surf 250 --dim $6 || FAIL=1
}
# T4.1a/b + T4.2: circle
run_check circle in.coupled 4 access access 2
run_check circle in.coupled 1 mesh mesh 2
run_check circle in.coupled 4 mesh mesh 2
run_check circle in.coupled.distributed 4 access dist_access 2
run_check circle in.coupled.distributed 4 mesh dist_mesh 2
# sphere
run_check sphere in.coupled 1 access access 3
run_check sphere in.coupled 4 access access 3
run_check sphere in.coupled 1 mesh mesh 3
run_check sphere in.coupled 4 mesh mesh 3
run_check sphere in.coupled.distributed 4 mesh dist_mesh 3
# T4.4: uncoupled twins (same input without fix precice, run 1000) vs the coupled access runs
for c in circle sphere; do
  for np in 1 4; do
    echo "=================== T4.4 $c np=$np uncoupled vs coupled"
    $P/tools/run_case.sh $P/phase4/cases/$c in.uncoupled $np uncoupled $SPA || FAIL=1
    A=$P/phase4/cases/$c/run_uncoupled_np$np; B=$P/phase4/cases/$c/run_access_np$np
    $PY -I $P/tools/compare_dumps.py $A/dump.surf.txt $B/dump.surf.txt || FAIL=1
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $A/log.uncoupled | awk '{$2="";print}' > $A/stats.txt
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $B/log.sparta | awk '{$2="";print}' > $B/stats.txt
    if cmp -s $A/stats.txt $B/stats.txt; then echo "stats identical ($(wc -l < $A/stats.txt) lines)"; else echo "stats MISMATCH"; diff $A/stats.txt $B/stats.txt | head -4; FAIL=1; fi
  done
done
echo "T4 MATRIX FAIL=$FAIL"
