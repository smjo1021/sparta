#!/bin/bash
# run_t3.sh <case: circle|sphere> <input> <np> <tag>
# Launches the Python mesh-check partner (background) and SPARTA (foreground) in one fresh run dir.
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
CASE=$1; IN=$2; NP=$3; TAG=$4
R=$P/phase3/cases/$CASE/run_${TAG}_np$NP
rm -rf "$R"; mkdir -p "$R"; for f in $P/phase3/cases/$CASE/*; do [ -f "$f" ] && cp "$f" "$R"/; done
cd "$R" || exit 1
$P/venv/bin/python -I $P/partners/partner_meshcheck.py precice-config.xml Probe SPARTA-Mesh partner_mesh.txt > partner.out 2>&1 &
PPID_=$!
/Users/ay807100/homebrew/bin/mpirun -np $NP $SPA -in $IN -log log.sparta > sparta.out 2>&1
SE=$?
wait $PPID_; PE=$?
echo "case=$CASE in=$IN np=$NP sparta_exit=$SE partner_exit=$PE"
grep -a -E "^Fix precice|Loop time" sparta.out | cut -c1-100
grep -a "PARTNER" partner.out
