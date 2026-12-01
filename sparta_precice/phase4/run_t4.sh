#!/bin/bash
# run_t4.sh <case circle|sphere> <input> <np> <mode access|mesh> <tag>
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
CASE=$1; IN=$2; NP=$3; MODE=$4; TAG=$5
if [ $CASE = circle ]; then DIM=2; else DIM=3; fi
R=$P/phase4/cases/$CASE/run_${TAG}_np$NP
rm -rf "$R"; mkdir -p "$R"; for f in $P/phase4/cases/$CASE/*; do [ -f "$f" ] && cp "$f" "$R"/; done
cp $P/phase4/config/precice-config-${MODE}${DIM}d.xml "$R"/precice-config.xml
cd "$R" || exit 1
$P/venv/bin/python -I $P/partners/partner_record.py precice-config.xml MR partner.txt --mode $MODE \
   --data HeatFlux Pressure Shear MassFlux HeatFlow --centroids centroids.txt > partner.out 2>&1 &
PP=$!
/Users/ay807100/homebrew/bin/mpirun -np $NP $SPA -in $IN -log log.sparta > sparta.out 2>&1
SE=$?; wait $PP; PE=$?
echo "case=$CASE in=$IN np=$NP mode=$MODE sparta_exit=$SE partner_exit=$PE"
grep -a -E "^Fix precice: (registered|coupling)|Loop time" sparta.out | cut -c1-100
grep -a "PARTNER" partner.out
