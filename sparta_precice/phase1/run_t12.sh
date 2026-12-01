#!/bin/bash
# T1.2 determinism: every case twice (tags a,b) at 1 and 4 ranks; compare dumps (tol 0) and stats lines.
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
PY=$P/venv/bin/python
CASES="adjust_circle adjust_sphere custom_file emit_surf sphere_dist"
FAIL=0
for c in $CASES; do
  for np in 1 4; do
    for tag in a b; do
      $P/tools/run_case.sh $P/phase1/cases/$c in.case $np $tag || FAIL=1
    done
    A=$P/phase1/cases/$c/run_a_np$np; B=$P/phase1/cases/$c/run_b_np$np
    echo "--- compare $c np=$np dump:"; $PY -I $P/tools/compare_dumps.py $A/dump.surf.txt $B/dump.surf.txt || FAIL=1
    # stats block: lines between "Step" header and "Loop time", drop the CPU column (col 2)
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $A/log.a | awk '{$2="";print}' > $A/stats.txt
    awk '/^Step/{f=1;next} /^Loop time/{f=0} f' $B/log.b | awk '{$2="";print}' > $B/stats.txt
    echo "--- compare $c np=$np stats (CPU column removed):"; if cmp -s $A/stats.txt $B/stats.txt; then echo "OK: identical ($(wc -l < $A/stats.txt) lines)"; else echo "MISMATCH"; diff $A/stats.txt $B/stats.txt | head -5; FAIL=1; fi
  done
done
echo "T1.2 overall FAIL=$FAIL"
