#!/bin/bash
# T2.2: binary (b) (package compiled, fix NOT used) on the 5 baseline cases, 1 and 4 ranks; compare to baseline (tol 0)
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
FAIL=0
for c in adjust_circle adjust_sphere custom_file emit_surf sphere_dist; do
  for np in 1 4; do
    $P/tools/run_case.sh $P/phase1/cases/$c in.case $np pkgb $SPA || FAIL=1
    R=$P/phase1/cases/$c/run_pkgb_np$np; B=$P/work/baseline_e071055f/$c/np$np
    echo "--- $c np=$np dump vs baseline:"; $PY -I $P/tools/compare_dumps.py $B/dump.surf.txt $R/dump.surf.txt || FAIL=1
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $B/log.a | awk '{$2="";print}' > $R/stats_base.txt
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $R/log.pkgb | awk '{$2="";print}' > $R/stats.txt
    if cmp -s $R/stats_base.txt $R/stats.txt; then echo "stats OK"; else echo "stats MISMATCH"; FAIL=1; fi
  done
done
echo "T2.2 overall FAIL=$FAIL"
