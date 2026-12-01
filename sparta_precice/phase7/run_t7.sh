#!/bin/bash
# run_t7.sh <tag> <config-xml> <input> <np> [partner-extra-args...] : coupled run in phase7/runs/<tag>_np<np>
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
TAG=$1; CFG=$2; IN=$3; NP=$4; shift 4
C=$P/phase7/cases/circle; R=$P/phase7/runs/${TAG}_np$NP; rm -rf "$R"; mkdir -p "$R"; for f in $C/*; do [ -f "$f" ] && cp "$f" "$R"/; done
cp "$CFG" "$R"/precice-config.xml; cp "$C/$IN" "$R"/in.coupled
cd "$R" || exit 1
(perl -e 'alarm 1200; exec @ARGV' $P/venv/bin/python -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt "$@" > partner.out 2>&1 &)
perl -e 'alarm 1200; exec @ARGV' /Users/ay807100/homebrew/bin/mpirun -np $NP $SPA -in in.coupled -log log.sparta > sparta.out 2>&1
SE=$?; sleep 1; pkill -9 -f partner_radeq.py 2>/dev/null; pkill -9 -f "spa_mac_mpi -in in.coupled" 2>/dev/null
echo "$TAG np=$NP sparta_exit=$SE; $(grep -a -c 'Fix precice: step' sparta.out) advances; $(grep -a 'coupling finished' sparta.out | sed 's/.*step //'); partner: $(grep -a -E 'PARTNER|Error' partner.out | head -1)"
