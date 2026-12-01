#!/bin/bash
# run_t8.sh <circle|sphere> <np> [config-xml] [sparta-binary] : native twin + coupled twin (partner_radeq)
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
CASE=$P/phase8/cases/$1; NP=$2; CFG=${3:-}; SPA=${4:-/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi}
TAG=${5:-coupled}
[ -f "$CASE/run_native_np$NP/dump.surf.txt" ] || $P/tools/run_case.sh $CASE in.native $NP native $SPA
R=$CASE/run_${TAG}_np$NP; rm -rf "$R"; mkdir -p "$R"; for f in $CASE/*; do [ -f "$f" ] && cp "$f" "$R"/; done
[ -n "$CFG" ] && cp "$CFG" "$R"/precice-config.xml
cd "$R" || exit 1
perl -e 'alarm 900; exec @ARGV' $P/venv/bin/python -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt > partner.out 2>&1 &
PP=$!
perl -e 'alarm 900; exec @ARGV' /Users/ay807100/homebrew/bin/mpirun -np $NP $SPA -in in.coupled -log log.sparta > sparta.out 2>&1
SE=$?; wait $PP; PE=$?
echo "coupled $1 np=$NP tag=$TAG sparta_exit=$SE partner_exit=$PE"; grep -a -E "^Fix precice: (registered|coupling)|Loop time|ERROR" sparta.out | sed 's/\x1b\[[0-9;]*m//g' | cut -c1-120; grep -a -E "PARTNER|Error|Traceback" partner.out | head -3
