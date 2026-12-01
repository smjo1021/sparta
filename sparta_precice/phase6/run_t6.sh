#!/bin/bash
# run_t6.sh <circle|sphere> <np> : native twin (run_case.sh, tag native) + coupled twin with partner_radeq
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
CASE=$P/phase6/cases/$1; NP=$2
$P/tools/run_case.sh $CASE in.native $NP native $SPA
R=$CASE/run_coupled_np$NP; rm -rf "$R"; mkdir -p "$R"; for f in $CASE/*; do [ -f "$f" ] && cp "$f" "$R"/; done
cd "$R" || exit 1
perl -e 'alarm 600; exec @ARGV' $P/venv/bin/python -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt > partner.out 2>&1 &
PP=$!
perl -e 'alarm 600; exec @ARGV' /Users/ay807100/homebrew/bin/mpirun -np $NP $SPA -in in.coupled -log log.sparta > sparta.out 2>&1
SE=$?; wait $PP; PE=$?
echo "coupled np=$NP sparta_exit=$SE partner_exit=$PE"; grep -a -E "^Fix precice: (registered|coupling)|Loop time|ERROR" sparta.out | cut -c1-100; grep -a -E "PARTNER|Error|Traceback" partner.out | head -3
